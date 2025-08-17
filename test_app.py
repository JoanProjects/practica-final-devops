import pytest
from app import app as flask_app

@pytest.fixture
def client():
    """Create a test client for the Flask app."""
    with flask_app.test_client() as client:
        yield client

def test_hello_world(client):
    """Test the main endpoint."""
    response = client.get('/')
    assert response.status_code == 200
    json_data = response.get_json()
    assert json_data['message'] == "Hello World! This is the final DevOps practice."