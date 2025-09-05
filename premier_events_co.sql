/*event_details(event_id, event_title, event_category, ticket_price), venue_details (venue_id, city, total_seats), ticket_details (ticket_id, event_id, venue_id, ticket_available) */

START TRANSACTION;

DROP TABLE IF EXISTS event_details, venue_details, ticket_details;

CREATE TABLE `premier_events_co`.`event_details` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(45) NOT NULL,
  `category` VARCHAR(45) NULL,
  `ticket_price` VARCHAR(45) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`),
  UNIQUE INDEX `id_UNIQUE` (`id` ASC) VISIBLE);
  
  CREATE TABLE `premier_events_co`.`venue_details` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(45) NOT NULL,
  `city` VARCHAR(45) NOT NULL,
  `total_seats` INT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `id_UNIQUE` (`id` ASC) VISIBLE);
  
  CREATE TABLE `premier_events_co`.`ticket_details` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `tickets_available` INT NOT NULL,
	`event_id` INT NOT NULL REFERENCES event_details(id),
    `venue_id` INT NOT NULL REFERENCES venue_details(id),
  PRIMARY KEY (`id`),
  UNIQUE INDEX `id_UNIQUE` (`id` ASC) VISIBLE
    );
    
    INSERT INTO event_details(title, category, ticket_price)
    VALUES ("A.R. Rahman", "Concert", 100.00);
    
    INSERT INTO venue_details(name, city, total_seats)
    VALUES ("Indian Classical Music", "St. Louis", 1000);
    
    INSERT INTO ticket_details(tickets_available, event_id, venue_id)
    VALUES (10, 1, 1);

COMMIT;