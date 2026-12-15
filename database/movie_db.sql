CREATE DATABASE movie_db;

USE movie_db;

CREATE TABLE movies (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    release_year INT NOT NULL,
    genre VARCHAR(100),
    description TEXT,
    director VARCHAR(150)
);

INSERT INTO movies (title, release_year, genre, description, director)
VALUES
    ('Monty Python''s Life of Brian', 1979, 'Comedy',
     'An absurdist British comedy following Brian, a young Judean who becomes involved with a ragtag group of rebels fighting against Roman rule.',
     'Terry Jones'),

    ('Barry Lyndon', 1975, 'Historical Drama',
     'A period drama, set in 18th-century Europe, based on the novel "The Luck of Barry Lyndon".',
     'Stanley Kubrick'),

    ('Mirror', 1975, 'Drama',
     'An experimental autobiographical Soviet film, exploring memories and childhood.',
     'Andrei Tarkovsky'),

    ('Once Upon a Time in... Hollywood', 2019, 'Comedy Drama',
     'An aging actor and his stunt double navigate the changing film industry in 1969 Hollywood.',
     'Quentin Tarantino'),

    ('The Good, the Bad and the Ugly', 1966, 'Western',
     'Three gunslingers compete to find a hidden fortune during the American Civil War.',
     'Sergio Leone'),

    ('Neon Genesis Evangelion: The End of Evangelion', 1997, 'Animated Science Fiction',
     'A psychological and experimental animated film exploring identity, isolation, and human existence.',
     'Hideaki Anno and Kazuya Tsurumaki'),

    ('The Lord of the Rings: The Fellowship of the Ring', 2001, 'Fantasy Adventure',
     'A young hobbit embarks on a dangerous journey through Middle-earth with a powerful ring.',
     'Peter Jackson'),

    ('12 Angry Men', 1957, 'Legal Drama',
     'Twelve jurors deliberate over a murder case while confronting their own prejudices.',
     'Sidney Lumet'),

    ('The Exorcist', 1973, 'Horror',
     'A mother seeks help from two priests after her daughter begins exhibiting demonic behavior.',
     'William Friedkin'),

    ('Amadeus', 1984, 'Historical Drama',
     'A fictionalized account of Mozart and his rivalry with fellow composer Antonio Salieri.',
     'Miloš Forman'),

    ('Rocky', 1976, 'Sports Drama',
     'A struggling Philadelphia boxer receives an unexpected opportunity to fight the heavyweight champion.',
     'John G. Avildsen'),

    ('Boogie Nights', 1997, 'Comedy Drama',
     'A young performer navigates fame and the changing adult film industry in California during the 1970s and 1980s.',
     'Paul Thomas Anderson'),

    ('Jurassic Park', 1993, 'Science Fiction Adventure',
     'A group of visitors tours an island theme park populated by genetically recreated dinosaurs.',
     'Steven Spielberg'),

    ('The Seventh Seal', 1957, 'Fantasy Drama',
     'A medieval knight confronts questions of faith, death, and existence during the Black Death.',
     'Ingmar Bergman'),

    ('8 1/2', 1963, 'Surrealist Drama',
     'A film director struggling with creative exhaustion reflects on his life, relationships, and artistic ambitions.',
     'Federico Fellini'),

    ('Network', 1976, 'Satirical Drama',
     'A television network exploits the emotional breakdown of a news anchor to increase its ratings.',
     'Sidney Lumet'),

    ('In the Name of the Father', 1993, 'Biographical Drama',
     'A young Irishman fights against a wrongful conviction in a case involving the British justice system.',
     'Jim Sheridan'),

    ('Alien', 1979, 'Science Fiction Horror',
     'The crew of a commercial spacecraft encounters a mysterious extraterrestrial threat.',
     'Ridley Scott'),

    ('Fargo', 1996, 'Crime Drama',
     'A financially desperate car salesman becomes involved in a criminal scheme in the American Midwest.',
     'Joel Coen'),

    ('The Passion of the Christ', 2004, 'Religious Drama',
     'A depiction of the final hours of Jesus Christ before and during his crucifixion.',
     'Mel Gibson'),

    ('Chinatown', 1974, 'Neo-Noir Mystery',
     'A private detective investigates a case involving corruption and deception in 1930s Los Angeles.',
     'Roman Polanski'),

    ('Psycho', 1960, 'Psychological Horror',
     'A woman traveling alone stops at an isolated motel operated by a mysterious young man.',
     'Alfred Hitchcock'),

    ('Sunset Boulevard', 1950, 'Film Noir',
     'A struggling screenwriter becomes involved with a forgotten silent film actress.',
     'Billy Wilder'),

    ('Mulholland Drive', 2001, 'Surrealist Mystery',
     'An aspiring actress encounters a mysterious woman suffering from amnesia in Los Angeles.',
     'David Lynch'),

    ('There Will Be Blood', 2007, 'Historical Drama',
     'An ambitious oil prospector pursues wealth and power during the early American oil boom.',
     'Paul Thomas Anderson'),

    ('Eyes Wide Shut', 1999, 'Psychological Drama',
     'A New York doctor embarks on a strange nighttime journey while questioning his marriage and desires.',
     'Stanley Kubrick'),

    ('Eraserhead', 1977, 'Surrealist Horror',
     'A young man struggles with fatherhood and isolation in a nightmarish industrial landscape.',
     'David Lynch'),

    ('The Descent', 2005, 'Horror',
     'A group of women becomes trapped while exploring an underground cave system.',
     'Neil Marshall'),

    ('Metropolis', 1927, 'Science Fiction',
     'A futuristic city is divided between a wealthy ruling class and an oppressed underground workforce.',
     'Fritz Lang'),

    ('Memories of Murder', 2003, 'Crime Thriller',
     'South Korean detectives investigate a series of murders in a rural community during the 1980s.',
     'Bong Joon-ho');

SELECT * FROM movies;