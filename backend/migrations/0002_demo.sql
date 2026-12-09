BEGIN;

-- 1. users
INSERT INTO users (name, email, password_hash, role)
VALUES
    ('张伟', 'zhangwei@example.com', '$2b$12$demo_hash_001', 'admin'),
    ('李明', 'liming@example.com', '$2b$12$demo_hash_002', 'member'),
    ('王芳', 'wangfang@example.com', '$2b$12$demo_hash_003', 'member'),
    ('赵强', 'zhaoqiang@example.com', '$2b$12$demo_hash_004', 'member');


-- 2. leads
INSERT INTO leads (name, company, email, phone, source, stage, status)
VALUES
    ('陈浩', '腾讯科技', 'chenhao@example.com', '13800000001', 'Website', 'New', 'Active'),
    ('刘洋', '阿里巴巴', 'liuyang@example.com', '13800000002', 'Referral', 'Contacted', 'Active'),
    ('孙丽', '字节跳动', 'sunli@example.com', '13800000003', 'Social Media', 'Qualified', 'Active'),
    ('周杰', '百度', 'zhoujie@example.com', '13800000004', 'Email', 'Unqualified', 'Inactive'),
    ('吴敏', '京东', 'wumin@example.com', '13800000005', 'Cold Call', 'New', 'Active'),
    ('郑凯', '网易', 'zhengkai@example.com', '13800000006', 'Other', 'Contacted', 'Active');


-- 3. customers
INSERT INTO customers (name, company, email, phone, notes)
VALUES
    ('马云', '阿里巴巴', 'mayun@example.com', '13900000001', '重点客户，关注企业级解决方案'),
    ('马化腾', '腾讯科技', 'mahuateng@example.com', '13900000002', '有长期合作意向'),
    ('李彦宏', '百度', 'liyanhong@example.com', '13900000003', '需要进一步沟通报价'),
    ('丁磊', '网易', 'dinglei@example.com', '13900000004', '已有初步合作');


-- 4. deals
INSERT INTO deals (name, customer_id, amount, stage, expected_close)
VALUES
    ('企业 CRM 系统采购', 1, 50000.00, 'Qualified', '2027-01-15'),
    ('云服务合作项目', 1, 120000.00, 'Contacted', '2027-02-20'),
    ('企业数据管理系统', 2, 80000.00, 'New', '2027-03-10'),
    ('技术支持服务合同', 3, 30000.00, 'Qualified', '2027-01-30'),
    ('软件定制开发项目', 4, 200000.00, 'Unqualified', '2027-04-01');


-- 5. activities
INSERT INTO activities (
    title, related_to, activity_type, due_at,
    status, notes, created_by
)
VALUES
    (
        '首次联系客户', 'Customer:1', 'Call',
        '2026-12-05 10:00:00+08', 'Completed',
        '介绍 CRM 系统的基本功能', 2
    ),
    (
        '讨论项目需求', 'Deal:1', 'Meeting',
        '2026-12-06 14:00:00+08', 'Pending',
        '讨论企业 CRM 系统的具体需求', 2
    ),
    (
        '发送产品报价', 'Customer:2', 'Email',
        '2026-12-07 09:00:00+08', 'Pending',
        '发送云服务报价单', 3
    ),
    (
        '跟进销售机会', 'Deal:3', 'Call',
        '2026-12-08 15:00:00+08', 'Pending',
        '确认客户采购意向', 4
    ),
    (
        '准备项目方案', 'Deal:4', 'Task',
        '2026-12-09 11:00:00+08', 'Completed',
        '完成初步技术方案', 1
    );


-- 6. reports
INSERT INTO reports (title, date_from, date_to, format, created_by)
VALUES
    (
        '2026年12月潜在客户统计',
        '2026-12-01', '2026-12-31', 'PDF', 1
    ),
    (
        '2026年第四季度销售机会统计',
        '2026-10-01', '2026-12-31', 'CSV', 1
    ),
    (
        '客户活动记录报表',
        '2026-11-01', '2026-12-04', 'PDF', 2
    );

COMMIT;