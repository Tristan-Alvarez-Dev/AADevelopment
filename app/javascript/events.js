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