# FileShare Pro

PHP + SQLite file sharing app with admin panel. Deployed on Render via Docker.

## Render environment variables
- `ADMIN_USERNAME` - admin ka username
- `ADMIN_PASSWORD` - admin ka password (pehli baar admin account isi se banta hai)
- `ADMIN_EMAIL` - (optional) admin ka email
- `PORT` - `80`

## Render disk
- Mount path: `/data` (uploads aur database dono yahin rehte hain)

## Admin panel
Login ke baad dashboard pe "Admin Panel" button dikhega (`/admin.php`).
