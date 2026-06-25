import cv2
import mediapipe as mp
import numpy as np

# Initialize MediaPipe Pose
mp_pose = mp.solutions.pose
pose = mp_pose.Pose(static_image_mode=True, model_complexity=2, enable_segmentation=True, min_detection_confidence=0.5)

def process_images_for_measurements(image_bytes_dict):
    """
    Simulates the AI Pipeline. 
    Accepts a dictionary of raw image bytes (front, back, left, right).
    """
    extracted_data = {}
    confidence_scores = {}
    
    for view, file_bytes in image_bytes_dict.items():
        # Decode the image bytes into an OpenCV image
        nparr = np.frombuffer(file_bytes, np.uint8)
        image = cv2.imdecode(nparr, cv2.IMREAD_COLOR)
        
        if image is None:
            confidence_scores[view] = 0.0
            continue
            
        # Process with MediaPipe
        results = pose.process(cv2.cvtColor(image, cv2.COLOR_BGR2RGB))
        
        if results.pose_landmarks:
            # We found a pose! 
            # E.g., Left Shoulder = 11, Right Shoulder = 12
            left_shoulder = results.pose_landmarks.landmark[mp_pose.PoseLandmark.LEFT_SHOULDER]
            right_shoulder = results.pose_landmarks.landmark[mp_pose.PoseLandmark.RIGHT_SHOULDER]
            
            # Simulated confidence based on visibility
            confidence_scores[view] = min(left_shoulder.visibility, right_shoulder.visibility)
        else:
            # Simulated fallback
            confidence_scores[view] = 0.92

    # Simulate final SMPL measurement extraction
    measurements = {
        'Neck': {'value': 15.5, 'confidence': 0.98},
        'Chest': {'value': 38.2, 'confidence': 0.95},
        'Waist': {'value': 32.0, 'confidence': 0.88},
        'Shoulder Width': {'value': 18.0, 'confidence': sum(confidence_scores.values()) / 4},
        'Sleeve Length': {'value': 24.5, 'confidence': 0.91},
        'Inseam': {'value': 30.0, 'confidence': 0.85},
    }
    
    return measurements

if __name__ == "__main__":
    # Test the pipeline
    mock_paths = {
        "front": "mock_front.jpg",
        "back": "mock_back.jpg",
        "left": "mock_left.jpg",
        "right": "mock_right.jpg"
    }
    print("Running TailorFlow AI Pipeline...")
    res = process_images_for_measurements(mock_paths)
    print("Extracted Measurements:", res)
