import express from 'express';
import fs from 'fs';
import path from 'path';

export class ImageServer {
    public app: express.Application;
    private photosPath: string;

    constructor() {
        this.app = express();
        this.photosPath = path.join(__dirname, '../../Data/GFX/Photos');
        this.setupRoutes();
    }

    private setupRoutes(): void {
        // Serve artist photos
        this.app.get('/artist-photo/:filename', (req: express.Request, res: express.Response) => {
            const filename = req.params.filename;
            
            // Try to find the image in Male folder first
            const malePath = path.join(this.photosPath, 'Male', filename);
            if (fs.existsSync(malePath)) {
                res.sendFile(malePath);
                return;
            }
            
            // Try Female folder
            const femalePath = path.join(this.photosPath, 'Female', filename);
            if (fs.existsSync(femalePath)) {
                res.sendFile(femalePath);
                return;
            }
            
            // Return default photo if not found
            const defaultPath = path.join(this.photosPath, 'Male', 'NoPhoto.jpg');
            if (fs.existsSync(defaultPath)) {
                res.sendFile(defaultPath);
                return;
            }
            
            // If no default, return 404
            res.status(404).send('Image not found');
        });

        // Serve record label logos
        this.app.get('/label-logo/:filename', (req: express.Request, res: express.Response) => {
            const filename = req.params.filename;
            const logosPath = path.join(__dirname, '../../Data/GFX/RecordLabelLogos');
            const logoPath = path.join(logosPath, filename);
            
            if (fs.existsSync(logoPath)) {
                res.sendFile(logoPath);
            } else {
                res.status(404).send('Logo not found');
            }
        });

        // Get available artist photos
        this.app.get('/artist-photos', (req: express.Request, res: express.Response) => {
            const photos = this.getAvailablePhotos();
            res.json(photos);
        });
    }

    private getAvailablePhotos(): Array<{filename: string, path: string, gender: string}> {
        const photos: Array<{filename: string, path: string, gender: string}> = [];
        
        // Scan Male folder
        const malePath = path.join(this.photosPath, 'Male');
        if (fs.existsSync(malePath)) {
            const maleFiles = fs.readdirSync(malePath)
                .filter(file => file.match(/\.(jpg|jpeg|png|gif)$/i))
                .map(file => ({
                    filename: file,
                    path: path.join('Male', file),
                    gender: 'Male'
                }));
            photos.push(...maleFiles);
        }

        // Scan Female folder
        const femalePath = path.join(this.photosPath, 'Female');
        if (fs.existsSync(femalePath)) {
            const femaleFiles = fs.readdirSync(femalePath)
                .filter(file => file.match(/\.(jpg|jpeg|png|gif)$/i))
                .map(file => ({
                    filename: file,
                    path: path.join('Female', file),
                    gender: 'Female'
                }));
            photos.push(...femaleFiles);
        }

        return photos;
    }

    // Find photo for specific artist
    findArtistPhoto(artistName: string): string {
        const photos = this.getAvailablePhotos();
        
        // Try exact match first
        let photo = photos.find(p => 
            p.filename.toLowerCase().includes(artistName.toLowerCase()) ||
            p.filename.toLowerCase().replace(/\s+/g, '').includes(artistName.toLowerCase().replace(/\s+/g, ''))
        );
        
        if (photo) return photo.filename;
        
        // Try partial matches
        const artistWords = artistName.toLowerCase().split(' ');
        for (const word of artistWords) {
            if (word.length > 2) {
                photo = photos.find(p => p.filename.toLowerCase().includes(word));
                if (photo) return photo.filename;
            }
        }
        
        // Return default photo
        return 'NoPhoto.jpg';
    }
}
