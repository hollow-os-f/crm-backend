//authentication
//password hashing
//jwt tokens
//`AuthUser` extractor

use argon2::{Argon2, PasswordHash, PasswordHasher, PasswordVerifier};
use axum::extract::FromRequestParts;
use axum::http::header::AUTHORIZATION;
use axum::http::request::Parts;
use chrono::{Duration, Utc};
use jsonwebtoken::{encode, EncodingKey, Header, DecodingKey, decode, Validation};
use serde::{Deserialize, Serialize};
use sqlx::{query_scalar, PgPool};
use crate::config::Config;
use crate::error::{AppError, AppResult};
use crate::state::AppState;

const TOKEN_LIFETIME_HOUR:i64 = 24;

pub fn hash_password(password: &str) -> AppResult<String> {
    Argon2::default()
        .hash_password(password.as_bytes())
        .map(|hash| hash.to_string())
        .map_err(|e| AppError::Internal(e.to_string()))
}

pub fn verify_password(password: &str, hash: &str) -> bool{
    match PasswordHash::new(hash) {
        Ok(parsed)=> {
            Argon2::default().verify_password(password.as_bytes(), &parsed).is_ok()
        }
        Err(_) => false,
    }
}
#[derive(Deserialize,Serialize)]
struct Claims{
    sub :i64,
    role:String,
    exp:usize,
}

pub fn create_token(user_id:i64,role:&str,secret:&str)->AppResult<String>{
    let expires=Utc::now()+Duration::hours(TOKEN_LIFETIME_HOUR);
    let claim = Claims{
        sub:user_id,
        role: role.to_string(),
        exp:expires.timestamp() as usize,
    };

    let key = EncodingKey::from_secret(secret.as_bytes())
        .map_err(|e| AppError::Internal(e.to_string()))?;

    let token= encode(&Header::default(),&claim,&key)
        .map_err(|e| AppError::Internal(e.to_string()))?;

    Ok(token)

}

pub struct AuthUser{
    pub user_id:i64,
    pub role:String,
}

impl AuthUser{
    pub fn require_admin(&self)->AppResult<()>{
        if self.role!="admin"{
            return Err(AppError::Forbidden);
        }
        Ok(())
    }
}

impl FromRequestParts<AppState> for AuthUser{
    type Rejection = AppError;

    async fn from_request_parts(parts: &mut Parts, state: &AppState) -> Result<Self, Self::Rejection> {
        let token = parts.headers.get("Authorization").and_then(|value| value.to_str().ok())
            .and_then(|value| value.strip_prefix("Bearer ")).ok_or(AppError::Unauthorized)?;

        let key = DecodingKey::from_secret(state.jwt_secret.as_bytes()).map_err(|e| AppError::Internal(e.to_string()))?;

        let data = decode::<Claims>(&token,&key,&Validation::default()).map_err(|e|AppError::Unauthorized)?;

        Ok(AuthUser{
            user_id:data.claims.sub,
            role:data.claims.role,
        })
    }
}

pub async fn create_first_admin(db: &PgPool, config:&Config)->AppResult<()>{
    let count: i64 = sqlx::query_scalar("SELECT COUNT(*) FROM users")
        .fetch_one(db).await?;

    if count >0 {
        return Ok(());
    }

    let hash = hash_password(&config.admin_password)?;
    sqlx::query("INSERT INTO users (name,email,password_hash,role) VALUES ($1,$2,$3,'admin')").bind(&config.admin_password).bind(&config.admin_email).bind(&hash).execute(db).await?;

    tracing::info!("Created first admin user:{}",&config.admin_username);

    Ok(())
}