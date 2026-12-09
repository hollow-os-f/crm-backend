create table users(
    id BIGSERIAL primary key ,
    name TEXT  NOT NULL ,
    email TEXT NOT NULL UNIQUE ,
    password_hash TEXT NOT NULL ,
    role TEXT NOT NULL DEFAULT 'member' CHECK ( role IN ('admin','member')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

create table leads(
    id BIGSERIAL  PRIMARY KEY ,
    name TEXT NOT NULL ,
    company TEXT NOT NULL DEFAULT '',
    email TEXT NOT NULL UNIQUE DEFAULT '',
    phone TEXT NOT NULL DEFAULT '',
    source TEXT NOT NULL DEFAULT 'Website' CHECK ( source IN ('Website','Referral','Social Media','Email','Cold Call','Other') ),
    stage TEXT NOT NULL DEFAULT 'New' CHECK ( stage IN ('New','Contacted','Qualified','Unqualified') ),
    status TEXT NOT NULL DEFAULT 'Active' CHECK ( status IN ('Active','Inactive')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

create table customers(
    id BIGSERIAL PRIMARY KEY ,
    name TEXT not null ,
    company TEXT NOT NULL DEFAULT '',
    email TEXT NOT NULL DEFAULT '',
    phone TEXT NOT NULL DEFAULT '',
    notes TEXT NOT NULL DEFAULT '',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

create table deals(
    id BIGSERIAL   primary key ,
    name TEXT NOT NULL ,
    customer_id BIGINT REFERENCES customers(id) ON DELETE SET NULL ,
    amount DOUBLE PRECISION NOT NULL DEFAULT 0 CHECK ( amount >=0 ),
    stage TEXT NOT NULL DEFAULT 'New' CHECK ( stage IN ('New','Contacted','Qualified','Unqualified') ),
    expected_close DATE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

create table activities(
    id BIGSERIAL PRIMARY KEY ,
    title TEXT NOT NULL ,
    related_to TEXT NOT NULL DEFAULT '',
    activity_type TEXT NOT NULL DEFAULT 'Call' CHECK ( activity_type IN ('Call','Meeting','Email','Task')),
    due_at TIMESTAMPTZ,
    status TEXT NOT NULL DEFAULT 'Pending' CHECK ( status IN ('Pending','Completed')),
    notes TEXT NOT NULL DEFAULT '',
    created_by BIGINT REFERENCES users(id) ON DELETE SET NULL ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

create table reports(
    id BIGSERIAL PRIMARY KEY ,
    title TEXT NOT NULL ,
    date_from DATE NOT NULL ,
    date_to DATE NOT NULL ,
    format TEXT NOT NULL DEFAULT 'PDF' CHECK ( format IN ('PDF','CSV') ),
    created_by BIGINT REFERENCES users(id) ON DELETE SET NULL ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CHECK ( date_from <= date_to )
);

create INDEX idx_leads_created_at ON leads (created_at);

create INDEX idx_deals_stage ON deals(stage);

create INDEX idx_customers_deals ON customers (id);

create INDEX idx_activities_due_at ON activities(due_at);
