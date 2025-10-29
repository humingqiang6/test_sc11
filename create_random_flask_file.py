import random
import string
import os

# Flask app code that returns JSON data
flask_code = '''from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_data():
    """A route that returns JSON data"""
    sample_data = {
        'id': random.randint(1, 1000),
        'name': 'Sample Data',
        'description': 'This is a sample JSON response from Flask',
        'status': 'active'
    }
    return jsonify(sample_data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({'message': 'Welcome to the Flask app!'})

if __name__ == '__main__':
    # Generate a random port number
    port = random.randint(5000, 9999)
    print(f"Starting Flask app on port {port}")
    app.run(debug=True, host='0.0.0.0', port=port)
'''

# Generate a random filename with 10 random characters
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
random_filepath = os.path.join('/workspace', random_filename)

# Write the Flask code to the randomly named file
with open(random_filepath, 'w') as f:
    f.write(flask_code)

print(f"Flask app saved to: {random_filepath}")