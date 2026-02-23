---
name: zero-shot-detection
description: Guide user through zero-shot object detection with SAM3, creating configs and running the detection script
---

# Zero-Shot Detection with SAM3

Use this skill when the user wants to:
- Run zero-shot object detection on images
- Create detection configs for SAM3
- Generate YOLO-format labels without training

## Process

### 1. Check Environment

First, verify the script exists and SAM3 environment is set up:

```bash
# Check script exists
ls -la /home/lenovo6/TiongKai/vessel-det2/zero_shot_detection.py

# Check SAM3 conda environment
conda env list | grep sam3
```

If script doesn't exist, guide user to create it first.

### 2. Gather Requirements

Ask the user:

1. **Input directory**: Where are the images?
2. **Output directory**: Where should results be saved?
3. **Classes**: What object classes do they want to detect?

For each class, ask:
- **Class label**: What should this class be called? (e.g., "boat")
- **Prompts**: What text descriptions match this class? (e.g., "ship", "fishing boat", "yacht")

### 3. Create Prompts Config

Create a JSON config file with the structure:

```json
{
  "0": {
    "label": "boat",
    "prompts": ["ship", "fishing boat", "yacht", "vessel"]
  },
  "1": {
    "label": "buoy",
    "prompts": ["buoy", "marker", "navigation buoy"]
  }
}
```

**Tips for prompts:**
- Include variations and synonyms
- Use specific descriptions when needed ("red boat", "small boat")
- 2-5 prompts per class is usually sufficient
- More prompts = better recall but slower processing

Save to a file (e.g., `prompts_config.json`)

### 4. Run Detection Script

Build and execute the command:

```bash
cd /home/lenovo6/TiongKai/vessel-det2

# Activate SAM3 environment
conda activate sam3

# Run detection
python zero_shot_detection.py \
  --input_dir <path_to_images> \
  --output_dir <path_to_output> \
  --prompts_config <path_to_config.json> \
  --conf_threshold 0.3 \
  --nms_threshold 0.5 \
  --device cuda
```

**Parameters to adjust:**
- `--conf_threshold`: Lower (0.2) = more detections, higher (0.5) = fewer but confident
- `--nms_threshold`: Higher (0.7) = keep more overlapping boxes
- `--device`: Use `cpu` if CUDA unavailable

### 5. Monitor Progress

Watch the logs for:
- Number of images discovered
- Processing progress per class
- Detection counts per image
- Any warnings or errors

### 6. Validate Outputs

Check the results:

```bash
# Verify output structure
ls -la <output_dir>/images/
ls -la <output_dir>/labels/

# Check summary
cat <output_dir>/detection_summary.txt

# Sample label file
head -5 <output_dir>/labels/*.txt
```

**Validation checks:**
- Images and labels match (same base filename)
- Label format: `class_id x_center y_center width height`
- All coordinates between 0 and 1
- Class IDs match config

### 7. Visualize (Optional)

Offer to create a visualization script to view detections:

```python
import cv2
from pathlib import Path

def visualize_detections(image_path, label_path):
    img = cv2.imread(str(image_path))
    h, w = img.shape[:2]

    with open(label_path) as f:
        for line in f:
            class_id, x, y, bw, bh = map(float, line.strip().split())

            # Convert YOLO to pixel coordinates
            x1 = int((x - bw/2) * w)
            y1 = int((y - bh/2) * h)
            x2 = int((x + bw/2) * w)
            y2 = int((y + bh/2) * h)

            # Draw box
            cv2.rectangle(img, (x1, y1), (x2, y2), (0, 255, 0), 2)
            cv2.putText(img, f"Class {int(class_id)}", (x1, y1-10),
                       cv2.FONT_HERSHEY_SIMPLEX, 0.5, (0, 255, 0), 2)

    return img
```

## Troubleshooting

### No detections found

- Try lowering `--conf_threshold` (e.g., 0.2)
- Try more specific prompts
- Check if objects actually exist in images

### CUDA out of memory

- Use `--device cpu`
- Process fewer images at once
- Use smaller images

### HuggingFace authentication error

```bash
huggingface-cli login
# Enter access token with SAM3 access
```

### Too many overlapping boxes

- Increase `--nms_threshold` (e.g., 0.7)
- Use more specific prompts

## Best Practices

1. **Start small**: Test on 5-10 images first
2. **Iterate on prompts**: Adjust based on results
3. **Balance thresholds**: Conf 0.3, NMS 0.5 is a good starting point
4. **Check outputs**: Always validate a few label files
5. **Use CUDA**: Much faster than CPU for large datasets
