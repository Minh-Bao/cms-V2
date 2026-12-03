# CMS_V2
Migration of the cms_blog project from Laravel 5.4 to laravel 8   
Use of of repository design pattern  
Replace Laravel/ui by fortify  
Use of Tall stack  

## Start with Docker or Sail

The Compose setup uses the PHP 8.0 runtime in `docker/8.0` and starts MySQL,
Redis, and MailHog. Docker Compose v2 is required.

```bash
make install
make start
make migrate
```

The application is available at <http://localhost:8000>. phpMyAdmin is at
<http://localhost:8081> and the MailHog dashboard is at
<http://localhost:8025>. `make install` builds the PHP image, installs Composer
and npm dependencies, and generates an application key if `.env` has none.

Useful commands:

```bash
make assets  # Build production CSS and JavaScript
make tests   # Run PHPUnit in the app container
make stop    # Stop containers and retain database volumes
make destroy # Remove containers and database/Redis volumes
```

To run Artisan directly, use `docker compose exec laravel.test php artisan`.
The Sail wrapper can also be used after `make install`, for example
`./vendor/bin/sail artisan migrate`.

For local development without Docker, install Composer and npm dependencies
with `composer install` and `npm ci`, then run `php artisan serve` and
`npm run development`. The database and mail host values in `.env` are set up
for Docker; change `DB_HOST` to `127.0.0.1` when using a local MySQL server.

After changing JavaScript or Sass sources, run `npm run development` while
using local Node.js, or `make assets` when using Docker.

## Edition rules 
- All method and variable in camelCase  
- Comment in english  
- Use of Repository and Interface  :!\ All eloquent call ar in the model or repository and all the logic in controller . Separate responsability  
- Separate Model class and other class  
- Create separate file for rules request  


## Stack (Tall)
- Laravel 8  
- Tailwind css  
- AlpineJS  
- Livewire  
- Compile sass and js with Mix ...

## Todo
- Rewrite Front and admin panel with tailwind and alpine...  
- Try to use Livewire to create blocs and separate logic controller for each "bloc module"  
- Replace carroussel (livewire or tailwind...?)   
- Replace front wyswig modal edition (livewire or tailwind...?)   
- Type hinting method when possible
- Make unit test 


The Laravel framework is open-sourced software licensed under the [MIT license](https://opensource.org/licenses/MIT).
#� �c�m�s�-�V�2�  ��   (∩｀-´)⊃━☆ﾟ.*･｡ﾟ            � �c�m�s�-�V�2�  ��   ◖ᵔᴥᵔ◗ ♪ ♫ ◖ᵔᴥᵔ◗ ♪ ♫

