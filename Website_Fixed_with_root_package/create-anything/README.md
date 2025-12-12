# Mwenezi Rural District Council Website

A modern, responsive website for the Mwenezi Rural District Council built with React Router v7, featuring a content management system and various administrative tools.

## Features

### Public Website
- **Hero Carousel**: Dynamic image slideshow with captions
- **About Section**: Mission, Vision, and Values
- **Staff Directory**: Team member profiles with contact information
- **Downloads Section**: Document management system
- **Interactive Map**: Google Maps integration (configurable)
- **Responsive Design**: Mobile-first design with Tailwind CSS

### Admin Dashboard
- **Secure Login**: Authentication system (demo credentials: admin/admin)
- **Content Management**: 
  - Hero slide management
  - About content editing
  - Staff member management
  - File upload system
- **Real-time Updates**: Immediate content updates
- **File Uploads**: Support for PDFs, images, documents

## Technology Stack

- **Frontend**: React 19, TypeScript, Tailwind CSS
- **Backend**: React Router v7 with Hono server
- **Database**: Neon PostgreSQL (with mock data fallback)
- **Build Tool**: Vite
- **UI Components**: Lucide React icons, Custom components
- **File Upload**: Built-in upload system

## Quick Start

### Prerequisites
- Node.js 18+ 
- npm or yarn package manager

### Installation

1. **Navigate to the web app directory:**
   ```bash
   cd create-anything/apps/web
   ```

2. **Install dependencies:**
   ```bash
   npm install --legacy-peer-deps
   ```

3. **Environment Setup:**
   
   Copy the example environment file:
   ```bash
   cp .env.example .env
   ```
   
   Configure your environment variables:
   ```env
   # Database (Optional - will use mock data if not set)
   DATABASE_URL=postgresql://username:password@hostname:5432/database?sslmode=require
   
   # Google Maps API (Optional - will show placeholder if not set)
   NEXT_PUBLIC_GOOGLE_MAPS_API_KEY=your_google_maps_api_key_here
   
   # Development
   NODE_ENV=development
   PORT=4000
   ```

4. **Start the development server:**
   ```bash
   npm run dev
   ```

5. **Access the application:**
   - **Public Website**: http://localhost:4000 (or the port shown in terminal)
   - **Admin Panel**: http://localhost:4000/admin

## Default Data

The application includes comprehensive mock data for demonstration:

### Hero Slides
- Welcome to Mwenezi Rural District Council
- Serving Our Community with Excellence  
- Building a Sustainable Future Together

### Staff Members
- Dr. Tendai Chikowore - Chief Executive Officer
- Mrs. Susan Matavire - Finance Director
- Eng. Michael Ruzivo - Engineering Director
- Ms. Patience Moyo - Health Services Manager
- Mr. James Ndlovu - Education Officer

### Downloads
- Annual Report 2024
- Budget Proposal 2025
- Council Meeting Minutes

## Admin Access

**Default Login Credentials:**
- Username: `admin`
- Password: `admin`

## Configuration Options

### Database Setup (Optional)

For production use, set up a Neon PostgreSQL database:

1. Create a free account at [Neon](https://neon.tech)
2. Create a new database project
3. Copy the connection string to your `.env` file
4. The database tables will be created automatically

### Google Maps Integration (Optional)

1. Get a Google Maps API key from [Google Cloud Console](https://console.cloud.google.com)
2. Enable the Maps JavaScript API
3. Add the key to your `.env` file:
   ```env
   NEXT_PUBLIC_GOOGLE_MAPS_API_KEY=your_api_key_here
   ```

## Project Structure

```
create-anything/apps/web/
├── src/
│   ├── app/
│   │   ├── api/           # API routes
│   │   │   ├── about/     # About content API
│   │   │   ├── admin/     # Admin authentication
│   │   │   ├── hero-slides/ # Hero carousel API
│   │   │   ├── staff/     # Staff management API
│   │   │   └── uploads/   # File upload API
│   │   ├── admin/         # Admin dashboard page
│   │   ├── page.jsx       # Home page
│   │   ├── root.tsx       # App root component
│   │   └── routes.ts      # Route configuration
│   ├── utils/             # Utility functions
│   └── __create/          # Framework files
├── public/                # Static assets
├── .env                   # Environment variables
├── package.json           # Dependencies
├── vite.config.ts         # Vite configuration
└── tailwind.config.js     # Tailwind configuration
```

## API Endpoints

### Public APIs
- `GET /api/about` - Get about content (mission, vision, values)
- `GET /api/hero-slides` - Get hero carousel slides
- `GET /api/staff` - Get staff directory
- `GET /api/uploads` - Get downloadable files

### Admin APIs
- `POST /api/admin/login` - Admin authentication
- `POST /api/hero-slides` - Add new hero slide
- `DELETE /api/hero-slides` - Delete hero slide
- `PUT /api/about` - Update about content
- `POST /api/staff` - Add staff member
- `DELETE /api/staff` - Delete staff member
- `POST /api/uploads` - Upload file
- `DELETE /api/uploads` - Delete file

## Development

### Adding New Features

1. **Add API Routes**: Create new files in `src/app/api/`
2. **Add Pages**: Create new `.jsx` files in `src/app/`
3. **Update Navigation**: Edit links in `page.jsx`
4. **Style Components**: Use Tailwind CSS classes

### Environment Variables

All sensitive configuration should be stored in environment variables:

```env
# Required for database functionality
DATABASE_URL=

# Required for map functionality  
NEXT_PUBLIC_GOOGLE_MAPS_API_KEY=

# Application settings
NODE_ENV=
PORT=
```

## Production Deployment

### Build for Production

```bash
npm run build
```

### Start Production Server

```bash
npm start
```

### Environment Requirements

- Node.js 18+
- PostgreSQL database (or Neon)
- Valid Google Maps API key (for maps)

## Troubleshooting

### Common Issues

1. **Port Already in Use**: The app will automatically try the next available port
2. **Database Connection**: Without `DATABASE_URL`, the app uses mock data
3. **Google Maps Error**: Without API key, a placeholder map is shown
4. **Build Errors**: Use `--legacy-peer-deps` flag when installing

### Reset to Mock Data

To clear all data and return to mock data:
```bash
# Remove database URL from .env
# Restart the server
npm run dev
```

## Support

For technical support or questions:
- Check the console logs for error messages
- Verify all environment variables are set correctly
- Ensure all dependencies are installed properly

## License

This project is proprietary and belongs to Mwenezi Rural District Council.