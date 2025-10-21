-- Таблица жанров
CREATE TABLE GENRES (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Таблица исполнителей
CREATE TABLE ARTISTS (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Таблица альбомов
CREATE TABLE ALBUMS (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    release_year INTEGER CHECK (release_year >= 1900)
);

-- Связь исполнителей и жанров (многие-ко-многим)
CREATE TABLE ARTIST_GENRES (
    artist_id INTEGER REFERENCES ARTISTS(id) ON DELETE CASCADE,
    genre_id INTEGER REFERENCES GENRES(id) ON DELETE CASCADE,
    PRIMARY KEY (artist_id, genre_id)
);

-- Связь исполнителей и альбомов (многие-ко-многим)
CREATE TABLE ARTIST_ALBUMS (
    artist_id INTEGER REFERENCES ARTISTS(id) ON DELETE CASCADE,
    album_id INTEGER REFERENCES ALBUMS(id) ON DELETE CASCADE,
    PRIMARY KEY (artist_id, album_id)
);

-- Таблица треков
CREATE TABLE TRACKS (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    duration INTEGER CHECK (duration > 0),
    album_id INTEGER NOT NULL REFERENCES ALBUMS(id) ON DELETE CASCADE
);

-- Таблица сборников
CREATE TABLE COMPILATIONS (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    release_year INTEGER CHECK (release_year >= 1900)
);

-- Связь сборников и треков (многие-ко-многим)
CREATE TABLE COMPILATION_TRACKS (
    compilation_id INTEGER REFERENCES COMPILATIONS(id) ON DELETE CASCADE,
    track_id INTEGER REFERENCES TRACKS(id) ON DELETE CASCADE,
    PRIMARY KEY (compilation_id, track_id)
);