CREATE TABLE `schema_migrations`(`filename` varchar(255) NOT NULL PRIMARY KEY);
CREATE TABLE `papers`(
  `id` integer NOT NULL PRIMARY KEY AUTOINCREMENT,
  `title` varchar(255),
  `author1first` varchar(255),
  `author1mid` varchar(255),
  `author1last` varchar(255),
  `author1workplace` varchar(255),
  `author2first` varchar(255),
  `author2mid` varchar(255),
  `author2last` varchar(255),
  `author2workplace` varchar(255),
  `author3first` varchar(255),
  `author3mid` varchar(255),
  `author3last` varchar(255),
  `author3workplace` varchar(255),
  `author4first` varchar(255),
  `author4mid` varchar(255),
  `author4last` varchar(255),
  `author4workplace` varchar(255),
  `author5first` varchar(255),
  `author5mid` varchar(255),
  `author5last` varchar(255),
  `author5workplace` varchar(255),
  `abstract` text,
  `creationdate` varchar(255),
  `sectionurlid` varchar(255),
  `papernumber` varchar(255),
  `filefunction` varchar(255),
  `jel` varchar(255),
  `keywords` varchar(255),
  `suppress` boolean,
  `wpid` integer,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL,
  `series_id` integer REFERENCES `series`,
  `url` varchar(255)
);
CREATE TABLE `users`(
  `id` integer NOT NULL PRIMARY KEY AUTOINCREMENT,
  `current_sign_in_at` timestamp,
  `last_sign_in_at` timestamp,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL,
  `provider` varchar(255),
  `uid` varchar(255),
  `role` varchar(255)
);
CREATE INDEX `users_provider_index` ON `users`(`provider`);
CREATE INDEX `users_uid_index` ON `users`(`uid`);
CREATE TABLE `series`(
  `id` integer NOT NULL PRIMARY KEY AUTOINCREMENT,
  `name` varchar(255),
  `provider_name` varchar(255),
  `provider_homepage` varchar(255),
  `provider_institution` varchar(255),
  `maintainer_name` varchar(255),
  `maintainer_email` varchar(255),
  `series_type` varchar(255),
  `handle` varchar(255),
  `sectionurlid` varchar(255),
  `base_url` varchar(255),
  `pri_handle` varchar(255),
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL
);
CREATE INDEX `index_papers_on_series_id` ON `papers`(`series_id`);
CREATE TABLE `archives`(
  `id` integer NOT NULL PRIMARY KEY AUTOINCREMENT,
  `handle` varchar(255),
  `name` varchar(255),
  `maintainer_email` varchar(255),
  `description` text,
  `url` varchar(255),
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL
);
INSERT INTO schema_migrations (filename) VALUES
('20160118041718_create_papers.rb'),
('20160118042726_devise_create_users.rb'),
('20160118044003_add_columns_to_users.rb'),
('20160127050613_add_role_to_users.rb'),
('20160127140018_create_series.rb'),
('20160127140624_add_series_to_papers.rb'),
('20160127172245_create_archives.rb'),
('20160304181821_add_paper_url.rb'),
('20260928175225_entra_id_users.rb');
