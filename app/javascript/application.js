// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"
import axios from 'axios';
window.axios = axios;

document.addEventListener("DOMContentLoaded", function() {
    debugger
    document.getElementsByClassName('.show').addEventListener("click", function() {
      debugger
      sendAxiosRequest();
    });
  
    function sendAxiosRequest() {
      const apiUrl = '/your-api-endpoint';
  
      axios.post(apiUrl, {
      })
      .then(response => {
      console.log(response.data);
    })
    .catch(error => {
      console.error('Error:', error);
    });
  }
});