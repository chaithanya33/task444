# React + Laravel Docker Deployment

## Project Structure
```
.
├── frontend/          # React application
├── backend/           # Laravel application
├── Dockerfile.react
├── Dockerfile.laravel
├── docker-compose.yml
├── nginx.conf
└── deploy-ec2.sh
```

## Local Development

1. Place your React app in `./frontend` directory
2. Place your Laravel app in `./backend` directory
3. Copy `.env.example` to `./backend/.env` and configure
4. Run: `docker-compose up -d`

## EC2 Deployment (Amazon Linux 2023)

1. Launch EC2 instance with Amazon Linux 2023
2. Configure Security Group:
   - Port 22 (SSH)
   - Port 80 (HTTP)
   - Port 443 (HTTPS - optional)

3. SSH into instance:
   ```bash
   ssh -i your-key.pem ec2-user@your-ec2-ip
   ```

4. Upload files or clone repository:
   ```bash
   scp -i your-key.pem -r ./* ec2-user@your-ec2-ip:/home/ec2-user/app
   ```

5. Run deployment script:
   ```bash
   chmod +x deploy-ec2.sh
   ./deploy-ec2.sh
   ```

6. After first run, logout and login again for Docker permissions

## Environment Variables

Update `backend/.env` with your production settings:
- Database credentials
- APP_KEY (generate with `php artisan key:generate`)
- APP_URL
- CORS settings

## Accessing Application

- Frontend: http://your-ec2-ip
- Backend API: http://your-ec2-ip/api
