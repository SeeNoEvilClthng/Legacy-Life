CREATE TABLE `admins` (
	`id` text PRIMARY KEY NOT NULL,
	`email` text NOT NULL,
	`role` text DEFAULT 'agent' NOT NULL,
	`created_at` text NOT NULL
);
--> statement-breakpoint
CREATE UNIQUE INDEX `admins_email_unique` ON `admins` (`email`);--> statement-breakpoint
CREATE TABLE `appointments` (
	`id` text PRIMARY KEY NOT NULL,
	`lead_id` text NOT NULL,
	`scheduled_at` text NOT NULL,
	`status` text NOT NULL,
	`external_id` text,
	`created_at` text NOT NULL
);
--> statement-breakpoint
CREATE TABLE `consents` (
	`id` text PRIMARY KEY NOT NULL,
	`lead_id` text,
	`scholarship_lead_id` text,
	`consent_type` text NOT NULL,
	`granted` integer NOT NULL,
	`language_version` text NOT NULL,
	`consent_timestamp` text NOT NULL,
	`ip_address` text,
	`user_agent` text
);
--> statement-breakpoint
CREATE TABLE `lead_activity` (
	`id` text PRIMARY KEY NOT NULL,
	`lead_id` text NOT NULL,
	`type` text NOT NULL,
	`detail` text,
	`created_at` text NOT NULL
);
--> statement-breakpoint
CREATE TABLE `lead_notes` (
	`id` text PRIMARY KEY NOT NULL,
	`lead_id` text NOT NULL,
	`body` text NOT NULL,
	`author_id` text,
	`created_at` text NOT NULL
);
--> statement-breakpoint
CREATE TABLE `leads` (
	`id` text PRIMARY KEY NOT NULL,
	`created_at` text NOT NULL,
	`updated_at` text NOT NULL,
	`first_name` text NOT NULL,
	`last_name` text NOT NULL,
	`email` text NOT NULL,
	`phone` text NOT NULL,
	`city` text,
	`state` text,
	`age_range` text,
	`interest` text,
	`primary_goal` text,
	`protecting` text,
	`desired_coverage` text,
	`existing_coverage` text,
	`health_category` text,
	`preferred_communication` text,
	`preferred_time` text,
	`source` text,
	`campaign` text,
	`utm_source` text,
	`utm_medium` text,
	`utm_campaign` text,
	`utm_content` text,
	`landing_page` text,
	`status` text DEFAULT 'New' NOT NULL,
	`assigned_to` text,
	`notes` text
);
--> statement-breakpoint
CREATE TABLE `scholarship_leads` (
	`id` text PRIMARY KEY NOT NULL,
	`created_at` text NOT NULL,
	`updated_at` text NOT NULL,
	`guardian_name` text NOT NULL,
	`student_name` text NOT NULL,
	`student_age_grade` text,
	`graduation_year` text,
	`email` text NOT NULL,
	`phone` text NOT NULL,
	`city_state` text NOT NULL,
	`status` text DEFAULT 'New' NOT NULL
);
--> statement-breakpoint
CREATE TABLE `settings` (
	`key` text PRIMARY KEY NOT NULL,
	`value` text NOT NULL,
	`updated_at` text NOT NULL
);
