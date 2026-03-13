const fs = require('fs');
const path = require('path');

// Data converter for ElektroMania original Pascal data to JSON
class DataConverter {
    constructor() {
        this.dataPath = path.join(__dirname, '../Data/OldFileSystem/XML');
        this.photosPath = path.join(__dirname, '../Data/GFX/Photos');
        this.outputPath = path.join(__dirname, '../data');
        this.ensureOutputDirectory();
        this.availablePhotos = this.getAvailablePhotos();
    }

    ensureOutputDirectory() {
        if (!fs.existsSync(this.outputPath)) {
            fs.mkdirSync(this.outputPath, { recursive: true });
        }
    }

    getAvailablePhotos() {
        const photos = [];
        
        // Scan Male folder
        const malePath = path.join(this.photosPath, 'Male');
        if (fs.existsSync(malePath)) {
            const maleFiles = fs.readdirSync(malePath)
                .filter(file => file.match(/\.(jpg|jpeg|png|gif)$/i));
            photos.push(...maleFiles);
        }

        // Scan Female folder
        const femalePath = path.join(this.photosPath, 'Female');
        if (fs.existsSync(femalePath)) {
            const femaleFiles = fs.readdirSync(femalePath)
                .filter(file => file.match(/\.(jpg|jpeg|png|gif)$/i));
            photos.push(...femaleFiles);
        }

        return photos;
    }

    findArtistPhoto(artistName) {
        // Try exact match first
        let photo = this.availablePhotos.find(p => 
            p.toLowerCase().includes(artistName.toLowerCase()) ||
            p.toLowerCase().replace(/\s+/g, '').includes(artistName.toLowerCase().replace(/\s+/g, ''))
        );
        
        if (photo) return photo;
        
        // Try partial matches
        const artistWords = artistName.toLowerCase().split(' ');
        for (const word of artistWords) {
            if (word.length > 2) {
                photo = this.availablePhotos.find(p => p.toLowerCase().includes(word));
                if (photo) return photo;
            }
        }
        
        // Return default photo
        return 'NoPhoto.jpg';
    }

    // Convert Record Labels
    convertRecordLabels() {
        console.log('Converting Record Labels...');
        const xmlContent = fs.readFileSync(path.join(this.dataPath, 'RecordLabels.xml'), 'utf8');
        
        // Simple XML parsing (you might want to use a proper XML parser for production)
        const labels = [];
        const labelMatches = xmlContent.match(/<RecordLabel>([\s\S]*?)<\/RecordLabel>/g);
        
        if (labelMatches) {
            labelMatches.forEach(labelMatch => {
                const nameMatch = labelMatch.match(/<Name>(.*?)<\/Name>/);
                const foundedYearMatch = labelMatch.match(/<FoundedYear>(.*?)<\/FoundedYear>/);
                const cashMatch = labelMatch.match(/<Cash>(.*?)<\/Cash>/);
                const staffSizeMatch = labelMatch.match(/<Staffsize>(.*?)<\/Staffsize>/);
                const mainGenreMatch = labelMatch.match(/<ReleasesMainGenre>(.*?)<\/ReleasesMainGenre>/);
                
                if (nameMatch) {
                    const label = {
                        id: this.generateId(),
                        name: nameMatch[1],
                        foundedYear: foundedYearMatch ? parseInt(foundedYearMatch[1]) : 2000,
                        money: cashMatch ? parseInt(cashMatch[1]) : 100000,
                        reputation: Math.floor(Math.random() * 30) + 50, // 50-80
                        staffSize: staffSizeMatch ? parseInt(staffSizeMatch[1]) : 5,
                        mainGenre: mainGenreMatch ? mainGenreMatch[1] : 'Electronic',
                        artists: [],
                        equipment: [],
                        expenses: [],
                        is_ai: true
                    };
                    labels.push(label);
                }
            });
        }

        fs.writeFileSync(path.join(this.outputPath, 'recordLabels.json'), JSON.stringify(labels, null, 2));
        console.log(`Converted ${labels.length} record labels`);
        return labels;
    }

    // Convert Artists
    convertArtists() {
        console.log('Converting Artists...');
        const xmlContent = fs.readFileSync(path.join(this.dataPath, 'artistpool_predefined.xml'), 'utf8');
        
        const artists = [];
        const bandMatches = xmlContent.match(/<Band>([\s\S]*?)<\/Band>/g);
        
        if (bandMatches) {
            bandMatches.forEach(bandMatch => {
                const nameMatch = bandMatch.match(/<Name>(.*?)<\/Name>/);
                const genreMatch = bandMatch.match(/<BandMainGenre>(.*?)<\/BandMainGenre>/);
                const startYearMatch = bandMatch.match(/<BandStartYear>(.*?)<\/BandStartYear>/);
                const soloProjectMatch = bandMatch.match(/<SoloProject>(.*?)<\/SoloProject>/);
                
                // Extract members
                const members = this.parseBandMembers(bandMatch);
                
                // Extract country from first member or band leader
                const bandLeader = members.find(m => m.bandLeader);
                const country = bandLeader ? bandLeader.country : 'Unknown';
                
                if (nameMatch) {
                    const artist = {
                        id: this.generateId(),
                        name: nameMatch[1],
                        type: soloProjectMatch === '1' ? 'solo' : 'band',
                        genre: genreMatch ? genreMatch[1] : 'Electronic',
                        country: country,
                        popularity: Math.floor(Math.random() * 40) + 30, // 30-70
                        skill: members.length > 0 ? 
                            Math.floor(members.reduce((sum, m) => sum + m.skills.mixing, 0) / members.length) : 
                            Math.floor(Math.random() * 40) + 40, // 40-80
                        labelId: '',
                        contractId: '',
                        happiness: Math.floor(Math.random() * 30) + 60, // 60-90
                        energy: Math.floor(Math.random() * 30) + 70, // 70-100
                        training_progress: 0,
                        startYear: startYearMatch ? parseInt(startYearMatch[1]) : 2000,
                        members: members,
                        photo: this.findBandPhoto(nameMatch[1])
                    };
                    artists.push(artist);
                }
            });
        }

        fs.writeFileSync(path.join(this.outputPath, 'artists.json'), JSON.stringify(artists, null, 2));
        console.log(`Converted ${artists.length} artists with detailed member data`);
        return artists;
    }

    parseBandMembers(bandMatch) {
        const members = [];
        const artistMatches = bandMatch.match(/<Artist>([\s\S]*?)<\/Artist>/g);
        
        if (artistMatches) {
            artistMatches.forEach(artistMatch => {
                const firstNameMatch = artistMatch.match(/<FirstName>(.*?)<\/FirstName>/);
                const lastNameMatch = artistMatch.match(/<LastName>(.*?)<\/LastName>/);
                const birthYearMatch = artistMatch.match(/<BirthYear>(.*?)<\/BirthYear>/);
                const bandLeaderMatch = artistMatch.match(/<BandLeader>(.*?)<\/BandLeader>/);
                const joinYearMatch = artistMatch.match(/<MemberJoinYear>(.*?)<\/MemberJoinYear>/);
                const leaveYearMatch = artistMatch.match(/<MemberLeaveYear>(.*?)<\/MemberLeaveYear>/);
                const handleMatch = artistMatch.match(/<Handle>(.*?)<\/Handle>/);
                const genderMatch = artistMatch.match(/<Gender>(.*?)<\/Gender>/);
                const countryMatch = artistMatch.match(/<Country>(.*?)<\/Country>/);
                const cityMatch = artistMatch.match(/<City>(.*?)<\/City>/);
                const memberPhotoMatch = artistMatch.match(/<MemberPhoto>(.*?)<\/MemberPhoto>/);
                const primaryRoleMatch = artistMatch.match(/<PrimaryRole>(.*?)<\/PrimaryRole>/);
                const secondaryRoleMatch = artistMatch.match(/<SecondaryRole>(.*?)<\/SecondaryRole>/);
                
                // Parse skills
                const skills = {
                    turntables: this.parseSkill(artistMatch, 'Turntables'),
                    playing: this.parseSkill(artistMatch, 'Playing'),
                    stagePresence: this.parseSkill(artistMatch, 'StagePresence'),
                    mixing: this.parseSkill(artistMatch, 'Mixing'),
                    composing: this.parseSkill(artistMatch, 'Composing'),
                    hardware: this.parseSkill(artistMatch, 'Hardware'),
                    software: this.parseSkill(artistMatch, 'Software'),
                    business: this.parseSkill(artistMatch, 'Business')
                };
                
                if (firstNameMatch && lastNameMatch) {
                    const member = {
                        id: this.generateId(),
                        firstName: firstNameMatch[1],
                        lastName: lastNameMatch[1],
                        fullName: `${firstNameMatch[1]} ${lastNameMatch[1]}`,
                        birthYear: birthYearMatch ? parseInt(birthYearMatch[1]) : 1980,
                        bandLeader: bandLeaderMatch ? parseInt(bandLeaderMatch[1]) === 1 : false,
                        joinYear: joinYearMatch ? parseInt(joinYearMatch[1]) : 2000,
                        leaveYear: leaveYearMatch && leaveYearMatch[1] !== '-1' ? parseInt(leaveYearMatch[1]) : undefined,
                        handle: handleMatch ? handleMatch[1] : '',
                        gender: genderMatch ? (genderMatch[1] === 'male' ? 'male' : 'female') : 'male',
                        country: countryMatch ? countryMatch[1] : 'Unknown',
                        city: cityMatch ? cityMatch[1] : '',
                        primaryRole: primaryRoleMatch ? primaryRoleMatch[1] : 'Producer',
                        secondaryRole: secondaryRoleMatch ? secondaryRoleMatch[1] : undefined,
                        skills: skills,
                        photo: memberPhotoMatch && memberPhotoMatch[1] ? memberPhotoMatch[1] : this.findMemberPhoto(firstNameMatch[1], lastNameMatch[1])
                    };
                    members.push(member);
                }
            });
        }
        
        return members;
    }

    parseSkill(artistMatch, skillName) {
        const match = artistMatch.match(new RegExp(`<${skillName}>(.*?)</${skillName}>`));
        return match ? parseInt(match[1]) : 50;
    }

    findMemberPhoto(firstName, lastName) {
        const fullName = `${firstName} ${lastName}`;
        return this.findArtistPhoto(fullName);
    }

    findBandPhoto(bandName) {
        const photos = this.getAvailablePhotos();
        
        // Try exact match first
        let photo = photos.find(p => 
            p.toLowerCase().includes(bandName.toLowerCase()) ||
            p.toLowerCase().replace(/\s+/g, '').includes(bandName.toLowerCase().replace(/\s+/g, ''))
        );
        
        if (photo) return photo;
        
        // Try partial matches
        const bandWords = bandName.toLowerCase().split(' ');
        for (const word of bandWords) {
            if (word.length > 2) {
                photo = photos.find(p => p.toLowerCase().includes(word));
                if (photo) return photo;
            }
        }
        
        // Return default photo
        return 'NoPhoto.jpg';
    }

    // Convert Genres
    convertGenres() {
        console.log('Converting Genres...');
        const xmlContent = fs.readFileSync(path.join(this.dataPath, 'Genres.xml'), 'utf8');
        
        const genres = [];
        const genreMatches = xmlContent.match(/<Genre name="(.*?)">([\s\S]*?)<\/Genre>/g);
        
        if (genreMatches) {
            genreMatches.forEach(genreMatch => {
                const nameMatch = genreMatch.match(/<Genre name="(.*?)">/);
                if (nameMatch) {
                    const genre = {
                        name: nameMatch[1],
                        subgenres: []
                    };
                    
                    // Extract subgenres
                    const subgenreMatches = genreMatch.match(/<Subgenre name="(.*?)">/g);
                    if (subgenreMatches) {
                        subgenreMatches.forEach(subMatch => {
                            const subNameMatch = subMatch.match(/<Subgenre name="(.*?)">/);
                            if (subNameMatch) {
                                genre.subgenres.push(subNameMatch[1]);
                            }
                        });
                    }
                    
                    genres.push(genre);
                }
            });
        }

        fs.writeFileSync(path.join(this.outputPath, 'genres.json'), JSON.stringify(genres, null, 2));
        console.log(`Converted ${genres.length} genres`);
        return genres;
    }

    // Convert Releases from multiple sources
    convertReleases() {
        console.log('Converting Releases...');
        const releases = [];
        
        // Convert predefined releases from NewPredefinedReleases.xml
        const predefinedReleases = this.convertPredefinedReleases();
        releases.push(...predefinedReleases);
        
        // Parse PredefDiscoGraphy from RecordLabels.xml (mods folder)
        const discographyReleases = this.convertPredefDiscography();
        releases.push(...discographyReleases);
        
        // Generate releases from RecordLabels.xml contract data (fallback)
        const generatedReleases = this.generateReleasesFromLabels();
        releases.push(...generatedReleases);
        
        fs.writeFileSync(path.join(this.outputPath, 'releases.json'), JSON.stringify(releases, null, 2));
        console.log(`Converted ${releases.length} releases (${predefinedReleases.length} predefined, ${discographyReleases.length} from discography, ${generatedReleases.length} generated)`);
        return releases;
    }

    convertPredefDiscography() {
        const releases = [];
        
        // Try to read from mods folder first
        const modsPath = path.join(__dirname, '../Data/Mods/base/XML/RecordLabels.xml');
        const originalPath = path.join(this.dataPath, 'RecordLabels.xml');
        
        let xmlContent = '';
        let sourceFile = '';
        
        if (fs.existsSync(modsPath)) {
            xmlContent = fs.readFileSync(modsPath, 'utf8');
            sourceFile = 'mods';
        } else if (fs.existsSync(originalPath)) {
            xmlContent = fs.readFileSync(originalPath, 'utf8');
            sourceFile = 'original';
        } else {
            console.log('No RecordLabels.xml found for discography parsing');
            return releases;
        }
        
        // Parse PredefDiscoGraphy sections
        const discographyMatches = xmlContent.match(/<PredefDiscoGraphy>([\s\S]*?)<\/PredefDiscoGraphy>/g);
        
        if (discographyMatches) {
            discographyMatches.forEach(discographyMatch => {
                const generatedReleaseMatches = discographyMatch.match(/<GeneratedRelease>([\s\S]*?)<\/GeneratedRelease>/g);
                
                if (generatedReleaseMatches) {
                    generatedReleaseMatches.forEach(releaseMatch => {
                        const release = this.parseGeneratedRelease(releaseMatch);
                        if (release) {
                            releases.push(release);
                        }
                    });
                }
            });
        }
        
        console.log(`Parsed ${releases.length} releases from PredefDiscoGraphy (${sourceFile})`);
        return releases;
    }

    parseGeneratedRelease(releaseMatch) {
        const artistMatch = releaseMatch.match(/<Artist>(.*?)<\/Artist>/);
        const titleMatch = releaseMatch.match(/<Title>(.*?)<\/Title>/);
        const recordLabelMatch = releaseMatch.match(/<RecordLabel>(.*?)<\/RecordLabel>/);
        const releaseGenreMatch = releaseMatch.match(/<ReleaseGenre>(.*?)<\/ReleaseGenre>/);
        const releaseFormatMatch = releaseMatch.match(/<ReleaseFormat>(.*?)<\/ReleaseFormat>/);
        const releaseTriggerDateMatch = releaseMatch.match(/<ReleaseTriggerDate>(.*?)<\/ReleaseTriggerDate>/);
        const releaseNotesMatch = releaseMatch.match(/<ReleaseNotes>(.*?)<\/ReleaseNotes>/);
        const cDrFlagMatch = releaseMatch.match(/<CDrFlag>(.*?)<\/CDrFlag>/);
        const releaseUIDMatch = releaseMatch.match(/<ReleaseUID>(.*?)<\/ReleaseUID>/);
        
        if (!artistMatch || !titleMatch) {
            return null;
        }
        
        // Parse tracklist
        const tracklist = this.parseGeneratedTracklist(releaseMatch);
        const totalLength = tracklist.reduce((sum, track) => sum + track.length, 0);
        
        // Parse format and subtype
        let format = 'Digital';
        let formatSubtype = 'Single';
        if (releaseFormatMatch) {
            const formatParts = releaseFormatMatch[1].split(' / ');
            format = formatParts[0] || 'Digital';
            formatSubtype = formatParts[1] || 'Single';
        }
        
        // Parse genre and subgenre
        let genre = 'Electronic';
        let subgenre = undefined;
        if (releaseGenreMatch) {
            const genreParts = releaseGenreMatch[1].split(' / ');
            genre = genreParts[0] || 'Electronic';
            subgenre = genreParts[1] || undefined;
        }
        
        // Parse release date
        let releaseDate = new Date();
        if (releaseTriggerDateMatch) {
            releaseDate = this.parseDate(releaseTriggerDateMatch[1]);
        }
        
        return {
            id: this.generateId(),
            title: titleMatch[1],
            artistId: artistMatch[1],
            labelId: recordLabelMatch ? recordLabelMatch[1] : '',
            releaseDate: releaseDate,
            genre: genre,
            subgenre: subgenre,
            rating: {
                rating_overall: Math.floor(Math.random() * 30) + 60,
                rating_melody: Math.floor(Math.random() * 30) + 60,
                rating_songquality: Math.floor(Math.random() * 30) + 60,
                rating_recordquality: Math.floor(Math.random() * 30) + 60,
                rating_variation: Math.floor(Math.random() * 30) + 60,
                rating_originality: Math.floor(Math.random() * 30) + 60
            },
            sales: Math.floor(Math.random() * 8000) + 2000,
            price: formatSubtype === 'Album' ? 14.99 : 9.99,
            promotion_budget: 0,
            chart_positions: new Map(),
            
            // Enhanced fields
            format: format,
            formatSubtype: formatSubtype,
            tracklist: tracklist,
            totalLength: totalLength,
            retailPrice: formatSubtype === 'Album' ? 14.99 : 9.99,
            isDemo: cDrFlagMatch ? cDrFlagMatch[1] === 'True' : false,
            variousArtists: false,
            releaseUID: releaseUIDMatch ? releaseUIDMatch[1] : undefined,
            labelHypeText: releaseNotesMatch ? this.cleanHtml(releaseNotesMatch[1]) : undefined
        };
    }

    parseGeneratedTracklist(releaseMatch) {
        const tracklist = [];
        const tracksContainerMatch = releaseMatch.match(/<TracksContainer>([\s\S]*?)<\/TracksContainer>/);
        
        if (tracksContainerMatch) {
            const discMatches = tracksContainerMatch[1].match(/<GeneratedDisc>([\s\S]*?)<\/GeneratedDisc>/g);
            
            if (discMatches) {
                discMatches.forEach(discMatch => {
                    const trackMatches = discMatch.match(/<GeneratedTrack[^>]*>(.*?)<\/GeneratedTrack>/g);
                    
                    if (trackMatches) {
                        trackMatches.forEach(trackMatch => {
                            const trackText = trackMatch.replace(/<\/?GeneratedTrack[^>]*>/g, '');
                            const lenMatch = trackMatch.match(/len="(\d+)"/);
                            const remixerMatch = trackMatch.match(/Remixer="([^"]*)"/);
                            const featuringMatch = trackMatch.match(/Featuring="([^"]*)"/);
                            const artistJoinMatch = trackMatch.match(/ArtistJoin="([^"]*)"/);
                            
                            // Parse track title and version
                            let title = trackText;
                            let version = 'Original Mix';
                            
                            // Extract version from title if it contains parentheses
                            const versionMatch = trackText.match(/^(.+?)\s*\((.+?)\)$/);
                            if (versionMatch) {
                                title = versionMatch[1];
                                version = versionMatch[2];
                            } else if (remixerMatch && remixerMatch[1]) {
                                version = `${remixerMatch[1]} Remix`;
                            }
                            
                            const track = {
                                id: this.generateId(),
                                title: title,
                                version: version,
                                artist: '', // Will be filled from parent artist
                                length: lenMatch ? parseInt(lenMatch[1]) : this.generateTrackLength(),
                                bpm: Math.floor(Math.random() * 40) + 120,
                                featuring: featuringMatch && featuringMatch[1] ? featuringMatch[1] : undefined,
                                remixer: remixerMatch && remixerMatch[1] ? remixerMatch[1] : undefined
                            };
                            tracklist.push(track);
                        });
                    }
                });
            }
        }
        
        return tracklist;
    }

    cleanHtml(htmlString) {
        if (!htmlString) return '';
        
        // Remove HTML tags and decode HTML entities
        return htmlString
            .replace(/<[^>]*>/g, '')
            .replace(/&amp;/g, '&')
            .replace(/&lt;/g, '<')
            .replace(/&gt;/g, '>')
            .replace(/&quot;/g, '"')
            .replace(/&#39;/g, "'")
            .replace(/&nbsp;/g, ' ')
            .trim();
    }

    convertPredefinedReleases() {
        const xmlContent = fs.readFileSync(path.join(this.dataPath, 'NewPredefinedReleases.xml'), 'utf8');
        const releases = [];
        const releaseMatches = xmlContent.match(/<Release>([\s\S]*?)<\/Release>/g);
        
        if (releaseMatches) {
            releaseMatches.forEach(releaseMatch => {
                const titleMatch = releaseMatch.match(/<Title>(.*?)<\/Title>/);
                const artistMatch = releaseMatch.match(/<Artist>(.*?)<\/Artist>/);
                const genreMatch = releaseMatch.match(/<Genre>(.*?)<\/Genre>/);
                const releaseDateMatch = releaseMatch.match(/<ReleaseDate>(.*?)<\/ReleaseDate>/);
                const recordLabelMatch = releaseMatch.match(/<RecordLabel>(.*?)<\/RecordLabel>/);
                const formatMatch = releaseMatch.match(/<Format>(.*?)<\/Format>/);
                const formatSubtypeMatch = releaseMatch.match(/<FormatSubtype>(.*?)<\/FormatSubtype>/);
                const retailPriceMatch = releaseMatch.match(/<RetailPrice>(.*?)<\/RetailPrice>/);
                const variousArtistsMatch = releaseMatch.match(/<VariousArtists>(.*?)<\/VariousArtists>/);
                const labelHypeTextMatch = releaseMatch.match(/<LabelHypeText>(.*?)<\/LabelHypeText>/);
                
                // Parse tracklist
                const tracklist = this.parseTracklist(releaseMatch);
                const totalLength = tracklist.reduce((sum, track) => sum + track.length, 0);
                
                if (titleMatch && artistMatch) {
                    const release = {
                        id: this.generateId(),
                        title: titleMatch[1],
                        artistId: artistMatch[1], // Will need to map to actual artist ID
                        labelId: recordLabelMatch ? recordLabelMatch[1] : '',
                        releaseDate: releaseDateMatch ? this.parseDate(releaseDateMatch[1]) : new Date(2024, Math.floor(Math.random() * 12), Math.floor(Math.random() * 28) + 1),
                        genre: genreMatch ? genreMatch[1].split(' / ')[0] : 'Electronic',
                        subgenre: genreMatch && genreMatch[1].includes(' / ') ? genreMatch[1].split(' / ')[1] : undefined,
                        rating: {
                            rating_overall: Math.floor(Math.random() * 40) + 60,
                            rating_melody: Math.floor(Math.random() * 40) + 60,
                            rating_songquality: Math.floor(Math.random() * 40) + 60,
                            rating_recordquality: Math.floor(Math.random() * 40) + 60,
                            rating_variation: Math.floor(Math.random() * 40) + 60,
                            rating_originality: Math.floor(Math.random() * 40) + 60
                        },
                        sales: Math.floor(Math.random() * 10000) + 1000,
                        price: retailPriceMatch ? parseFloat(retailPriceMatch[1]) : 9.99,
                        promotion_budget: 0,
                        chart_positions: new Map(),
                        
                        // Enhanced fields
                        format: formatMatch ? formatMatch[1] : 'CD',
                        formatSubtype: formatSubtypeMatch ? formatSubtypeMatch[1] : undefined,
                        tracklist: tracklist,
                        totalLength: totalLength,
                        retailPrice: retailPriceMatch ? parseFloat(retailPriceMatch[1]) : undefined,
                        isDemo: false,
                        variousArtists: variousArtistsMatch ? variousArtistsMatch[1] === 'True' : false,
                        labelHypeText: labelHypeTextMatch ? labelHypeTextMatch[1] : undefined
                    };
                    releases.push(release);
                }
            });
        }
        
        return releases;
    }

    generateReleasesFromLabels() {
        const releases = [];
        const xmlContent = fs.readFileSync(path.join(this.dataPath, 'RecordLabels.xml'), 'utf8');
        const labelMatches = xmlContent.match(/<RecordLabel>([\s\S]*?)<\/RecordLabel>/g);
        
        if (labelMatches) {
            labelMatches.forEach(labelMatch => {
                const labelNameMatch = labelMatch.match(/<Name>(.*?)<\/Name>/);
                const contractMatches = labelMatch.match(/<Contract[^>]*>(.*?)<\/Contract>/g);
                
                if (labelNameMatch && contractMatches) {
                    contractMatches.forEach(contractMatch => {
                        const artistNameMatch = contractMatch.match(/>(.*?)</);
                        const releaseSinglesMatch = contractMatch.match(/release_singles="(\d+)"/);
                        const releaseAlbumsMatch = contractMatch.match(/release_albums="(\d+)"/);
                        
                        if (artistNameMatch && (releaseSinglesMatch || releaseAlbumsMatch)) {
                            const totalReleases = (releaseSinglesMatch ? parseInt(releaseSinglesMatch[1]) : 0) + 
                                               (releaseAlbumsMatch ? parseInt(releaseAlbumsMatch[1]) : 0);
                            
                            // Generate releases for this artist on this label
                            for (let i = 0; i < totalReleases; i++) {
                                const isAlbum = i >= (releaseSinglesMatch ? parseInt(releaseSinglesMatch[1]) : 0);
                                const releaseNumber = i + 1;
                                
                                const release = {
                                    id: this.generateId(),
                                    title: this.generateReleaseTitle(artistNameMatch[1], isAlbum, releaseNumber),
                                    artistId: artistNameMatch[1],
                                    labelId: labelNameMatch[1],
                                    releaseDate: this.generateRandomDate(2000, 2024),
                                    genre: this.getRandomGenre(),
                                    subgenre: this.getRandomSubgenre(),
                                    rating: {
                                        rating_overall: Math.floor(Math.random() * 30) + 50,
                                        rating_melody: Math.floor(Math.random() * 30) + 50,
                                        rating_songquality: Math.floor(Math.random() * 30) + 50,
                                        rating_recordquality: Math.floor(Math.random() * 30) + 50,
                                        rating_variation: Math.floor(Math.random() * 30) + 50,
                                        rating_originality: Math.floor(Math.random() * 30) + 50
                                    },
                                    sales: Math.floor(Math.random() * 5000) + 500,
                                    price: isAlbum ? 14.99 : 9.99,
                                    promotion_budget: 0,
                                    chart_positions: new Map(),
                                    
                                    // Enhanced fields
                                    format: isAlbum ? 'Album' : 'Single',
                                    tracklist: this.generateTracklistForRelease(artistNameMatch[1], isAlbum),
                                    totalLength: 0, // Will be calculated below
                                    retailPrice: isAlbum ? 14.99 : 9.99,
                                    isDemo: false,
                                    variousArtists: false,
                                    releaseNumber: releaseNumber
                                };
                                
                                // Calculate total length
                                release.totalLength = release.tracklist.reduce((sum, track) => sum + track.length, 0);
                                
                                releases.push(release);
                            }
                        }
                    });
                }
            });
        }
        
        return releases;
    }

    generateReleaseTitle(artistName, isAlbum, releaseNumber) {
        const prefixes = isAlbum ? 
            ['The ', '', 'Anniversary Edition', 'Special Edition', 'Remastered'] :
            ['', 'Vol. ', 'Part ', 'Remixes', 'Club Mix'];
        
        const suffixes = isAlbum ?
            ['LP', 'Album', 'Collection'] :
            ['Single', 'EP', 'Maxi', 'Edit'];
        
        const prefix = prefixes[Math.floor(Math.random() * prefixes.length)];
        const suffix = suffixes[Math.floor(Math.random() * suffixes.length)];
        
        return `${prefix}${artistName} ${releaseNumber}${suffix}`;
    }

    generateTracklistForRelease(artistName, isAlbum) {
        const tracks = [];
        const trackCount = isAlbum ? Math.floor(Math.random() * 8) + 8 : Math.floor(Math.random() * 3) + 2;
        
        for (let i = 0; i < trackCount; i++) {
            const track = {
                id: this.generateId(),
                title: this.generateTrackTitle(artistName, i + 1, isAlbum),
                version: i === 0 ? 'Original Mix' : this.getRandomRemixVersion(),
                artist: artistName,
                length: this.generateTrackLength(),
                bpm: Math.floor(Math.random() * 40) + 120
            };
            tracks.push(track);
        }
        
        return tracks;
    }

    generateTrackTitle(artistName, trackNumber, isAlbum) {
        const adjectives = ['Epic', 'Massive', 'Incredible', 'Amazing', 'Stunning', 'Powerful', 'Magical', 'Mystical'];
        const nouns = ['Journey', 'Experience', 'Adventure', 'Discovery', 'Quest', 'Mission', 'Vision', 'Dream'];
        
        const adjective = adjectives[Math.floor(Math.random() * adjectives.length)];
        const noun = nouns[Math.floor(Math.random() * nouns.length)];
        
        if (isAlbum) {
            return `${adjective} ${noun}`;
        } else {
            return `${adjective} ${noun} (Part ${trackNumber})`;
        }
    }

    getRandomRemixVersion() {
        const versions = [
            'Club Mix', 'Radio Edit', 'Extended Mix', 'Dub Mix', 
            'Instrumental', 'Acoustic', 'Techno Remix', 'House Mix',
            'Progressive Mix', 'Hardstyle Remix', 'Trance Mix', 'Electro Mix'
        ];
        return versions[Math.floor(Math.random() * versions.length)];
    }

    getRandomGenre() {
        const genres = ['Trance', 'House', 'Techno', 'Hardcore', 'Psytrance', 'Progressive', 'Electro', 'Ambient', 'DnB', 'Drum & Bass'];
        return genres[Math.floor(Math.random() * genres.length)];
    }

    getRandomSubgenre() {
        const subgenres = [
            'Progressive Trance', 'Melodic Trance', 'Tech Trance', 'Uplifting Trance',
            'Deep House', 'Tech House', 'Progressive House', 'Electro House',
            'Hard Techno', 'Industrial Techno', 'Minimal Techno',
            'Darkpsy', 'Full On', 'Forest Psytrance', 'Suomisaundi',
            'Ambient', 'Chillout', 'Downtempo', 'IDM',
            'Jump-Up', 'Liquid Funk', 'Neurofunk', 'Glitch Hop'
        ];
        return subgenres[Math.floor(Math.random() * subgenres.length)];
    }

    generateRandomDate(startYear, endYear) {
        const year = Math.floor(Math.random() * (endYear - startYear + 1)) + startYear;
        const month = Math.floor(Math.random() * 12);
        const day = Math.floor(Math.random() * 28) + 1;
        return new Date(year, month, day);
    }

    parseTracklist(releaseMatch) {
        const tracklist = [];
        const tracklistMatch = releaseMatch.match(/<Tracklist>([\s\S]*?)<\/Tracklist>/);
        
        if (tracklistMatch) {
            const trackMatches = tracklistMatch[1].match(/<Track[^>]*>(.*?)<\/Track>/g);
            
            if (trackMatches) {
                trackMatches.forEach(trackMatch => {
                    const trackText = trackMatch.replace(/<\/?Track[^>]*>/g, '');
                    const versionMatch = trackMatch.match(/versionparam="(.*?)"/);
                    const featuringMatch = trackMatch.match(/featuring="(.*?)"/);
                    
                    // Parse length (generate realistic lengths based on genre)
                    const length = this.generateTrackLength();
                    
                    const track = {
                        id: this.generateId(),
                        title: trackText,
                        version: versionMatch ? versionMatch[1] : 'Original Mix',
                        artist: '', // Will be filled from parent artist
                        length: length,
                        bpm: Math.floor(Math.random() * 40) + 120, // 120-160 BPM
                        featuring: featuringMatch ? featuringMatch[1] : undefined
                    };
                    tracklist.push(track);
                });
            }
        }
        
        return tracklist;
    }

    generateTrackLength() {
        // Generate realistic track lengths (3-8 minutes in seconds)
        return Math.floor(Math.random() * 300) + 180; // 180-480 seconds
    }

    parseDate(dateString) {
        // Parse DD.MM.YYYY format
        const parts = dateString.split('.');
        if (parts.length === 3) {
            return new Date(parseInt(parts[2]), parseInt(parts[1]) - 1, parseInt(parts[0]));
        }
        return new Date();
    }

    // Convert Equipment
    convertEquipment() {
        console.log('Converting Equipment...');
        
        // Since there's no equipment XML, create some realistic equipment based on music production
        const equipment = [
            {
                id: this.generateId(),
                name: 'Professional Synthesizer',
                type: 'hardware',
                category: 'synth',
                quality: 85,
                price: 2000,
                maintenance_cost: 50,
                owned: false
            },
            {
                id: this.generateId(),
                name: 'DAW Software Pro',
                type: 'software',
                category: 'daw',
                quality: 90,
                price: 500,
                maintenance_cost: 20,
                owned: false
            },
            {
                id: this.generateId(),
                name: 'Mixing Console',
                type: 'hardware',
                category: 'mixing',
                quality: 75,
                price: 1500,
                maintenance_cost: 40,
                owned: false
            },
            {
                id: this.generateId(),
                name: 'Audio Interface',
                type: 'hardware',
                category: 'interface',
                quality: 70,
                price: 800,
                maintenance_cost: 15,
                owned: false
            },
            {
                id: this.generateId(),
                name: 'Studio Monitors',
                type: 'hardware',
                category: 'monitors',
                quality: 80,
                price: 1200,
                maintenance_cost: 30,
                owned: false
            },
            {
                id: this.generateId(),
                name: 'MIDI Controller',
                type: 'hardware',
                category: 'controller',
                quality: 65,
                price: 600,
                maintenance_cost: 10,
                owned: false
            }
        ];

        fs.writeFileSync(path.join(this.outputPath, 'equipment.json'), JSON.stringify(equipment, null, 2));
        console.log(`Created ${equipment.length} equipment items`);
        return equipment;
    }

    // Convert Radio Stations
    convertRadioStations() {
        console.log('Converting Radio Stations...');
        
        // Create radio stations based on genres
        const radioStations = [
            {
                id: this.generateId(),
                name: 'Electro FM',
                genre: 'Electronic',
                reach: 1000000,
                cost_per_play: 100,
                playlist_slots: 20
            },
            {
                id: this.generateId(),
                name: 'Techno Radio',
                genre: 'Techno',
                reach: 750000,
                cost_per_play: 80,
                playlist_slots: 15
            },
            {
                id: this.generateId(),
                name: 'House Beats',
                genre: 'House',
                reach: 600000,
                cost_per_play: 60,
                playlist_slots: 12
            },
            {
                id: this.generateId(),
                name: 'Trance Nation',
                genre: 'Trance',
                reach: 500000,
                cost_per_play: 50,
                playlist_slots: 10
            },
            {
                id: this.generateId(),
                name: 'Progressive FM',
                genre: 'Progressive',
                reach: 400000,
                cost_per_play: 45,
                playlist_slots: 8
            }
        ];

        fs.writeFileSync(path.join(this.outputPath, 'radioStations.json'), JSON.stringify(radioStations, null, 2));
        console.log(`Created ${radioStations.length} radio stations`);
        return radioStations;
    }

    generateId() {
        return Math.random().toString(36).substr(2, 9);
    }

    // Run all conversions
    async convertAll() {
        console.log('Starting data conversion...');
        
        const recordLabels = this.convertRecordLabels();
        const artists = this.convertArtists();
        const genres = this.convertGenres();
        const releases = this.convertReleases();
        const equipment = this.convertEquipment();
        const radioStations = this.convertRadioStations();
        
        // Create a combined game data file
        const gameData = {
            recordLabels,
            artists,
            genres,
            releases,
            equipment,
            radioStations,
            conversionDate: new Date().toISOString()
        };
        
        fs.writeFileSync(path.join(this.outputPath, 'gameData.json'), JSON.stringify(gameData, null, 2));
        
        console.log('Data conversion completed!');
        console.log(`- ${recordLabels.length} record labels`);
        console.log(`- ${artists.length} artists`);
        console.log(`- ${genres.length} genres`);
        console.log(`- ${releases.length} releases`);
        console.log(`- ${equipment.length} equipment items`);
        console.log(`- ${radioStations.length} radio stations`);
        
        return gameData;
    }
}

// Run the converter
if (require.main === module) {
    const converter = new DataConverter();
    converter.convertAll().catch(console.error);
}

module.exports = DataConverter;
