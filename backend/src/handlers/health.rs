use axum::extract::State;
use axum::Json;
use dotenvy::var;
use serde_json::{json, Value};
use crate::error::AppResult;
use crate::state::AppState;

pub async fn health(
    State(state): State<AppState>,
)->AppResult<Json<Value>>{
    sqlx::query("SELECT 1")
        .execute(&state.db)
        .await?;

    Ok(Json(json!({"status":"ok"})))
}