use chrono::{Utc, DateTime};
use serde::{Deserialize, Serialize};

#[derive(Serialize,Deserialize,sqlx::FromRow)]
pub struct User{
    pub id :i32,
    pub name :String,
    pub email :String,
    pub role :String,
    pub create_at: DateTime<Utc>
}