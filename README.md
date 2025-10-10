# cust-management
Customer Management Application
Built on Ruby on Rails, Postgresql and Docker.

Setup Instructions

1. Clone the repository<br>

```bash
git clone https://github.com/yourusername/customer-management.git
cd customer-management
```

2. Build and start docker containers<br>
<sub> doing this will mount the postgresql and the codebase to the container</sub>
```bash
docker-compose up --build
```

3. Database Setup<br>
<sub>inside the rails container run the ff: commands</sub>
```bash
docker-compose exec web bash
```
<sub>then</sub>
```bash
rails db:create db:migrate
```

4.Running Specs<br>
```bash
rspec
```

<br><br>
LINK TO ACCESS API DOCUMENTATION
```bash
bj4v593ydc.apidog.io
```
