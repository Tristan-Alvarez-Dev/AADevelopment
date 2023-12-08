// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"
import axios from 'axios';
window.axios = axios;

document.addEventListener('DOMContentLoaded', function() {
    debugger
});