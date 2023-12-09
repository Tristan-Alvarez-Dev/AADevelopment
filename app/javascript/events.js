document.addEventListener("DOMContentLoaded", function() {
  var alertElement = document.querySelector('.alert');
  var noticeElement = document.querySelector('.notice');

  if (alertElement) {
    setTimeout(function() {
      alertElement.remove()
    }, 3000);
  }

  if (noticeElement) {
    setTimeout(function() {
      noticeElement.remove()
    }, 3000);
  }

  document.getElementById('all-events-btn').addEventListener('click', function(event) {
    event.preventDefault();
    fetch('/api/v1/events')
      .then(response => response.text())
      .then(data => {
        document.body.innerHTML = data;
      })
      .catch(error => console.error('Error fetching events:', error));
  });    
})

function deleteEvent(button) {
  const eventId = button.dataset.id;

  const confirmation = confirm('Are you sure you want to delete this event?')
  if (!confirmation) {
    return;
  }

  const csrfToken = document.querySelector('meta[name="csrf-token"]').getAttribute('content');

  fetch(`/api/v1/events/${eventId}`, {
      method: 'DELETE',
      headers: {
        'Content-Type': 'application/json',
        'X-CSRF-Token': csrfToken,
      },
    })
    .then(response => {
      if (!response.ok) {
        throw new Error(`HTTP error! Status: ${response.status}`)
      }
      return response.json();
    })
    .then(data => {
      console.log('Event deleted successfully:', data)
    })
    .catch(error => {
      console.error('Error deleting event:', error)
    })

    window.location.href = '/api/v1/events'
  }

function showEvent(button) {
  const id = button.dataset.id;

  fetch(`/api/v1/events/${id}`)
    .then(response => response.text())
    .then(data => {
      document.body.innerHTML = data
    })
    .catch(error => console.error('Error fetching event:', error))
}

function editEvent(button) {
  const id = button.dataset.id;
  const csrfToken = document.querySelector('meta[name="csrf-token"]').getAttribute('content');

  fetch(`/api/v1/events/${id}/edit`)
    .then(response => response.text())
    .then(data => {
      document.body.innerHTML = data
    })
    .catch(error => console.error('Error fetching event:', error))
}