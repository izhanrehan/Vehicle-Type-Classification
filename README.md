Yeh raha aapke `README.md` ka clean aur ready-to-paste version. Ismein clone URL, output consistency, aur example prediction contradiction ko fix kar diya gaya hai. Jahan `[Add Dataset Link Here]` ya `[Add role]` likha hai, wahan apne actual links aur roles paste kar dein.

```markdown
# Vehicle Type Classification

A machine learning project for classifying vehicle images into four categories: **Bus**, **Car**, **Truck**, and **Motorcycle**. It uses Convolutional Neural Networks (CNNs) with Transfer Learning (**MobileNetV2**, **ResNet50**, and **DenseNet121**) to compare performance and evaluate accuracy.

## Features
* **Model Training:** Transfer learning with MobileNetV2, ResNet50, and DenseNet121, using class weights for imbalance and data augmentation (rotation, flipping, zooming).
* **Single Image Prediction:** Predicts a single vehicle image and visualizes the true label, predicted label, and class confidence scores.
* **Random Image Testing:** Samples random images from the dataset to generate visual prediction grids and confidence charts.
* **Data Preparation:** Utility script to batch-rename dataset files for consistent organization.
* **Evaluation:** Generates confusion matrices (heatmaps) and classification reports for each trained model.

## Dataset
The dataset contains subfolders for `Bus`, `Car`, `Truck`, and `Motorcycle`.
* **Download Link:** [Add Dataset Link Here]

## Folder Structure
```text
Vehicle-Type-Classification/
├── dataset/                    # Subfolders for Bus, Car, Truck, Motorcycle
├── modelAccuracyAndEpochs/     # Training and validation accuracy plots
├── prediction/                 # Saved prediction outputs per model
│   └── <ModelName>/
│       ├── singleimagetest/
│       └── randomimagestest/
├── model.py                    # Train and save MobileNetV2
├── model2.py                   # Train and save ResNet50
├── model3.py                   # Train and save DenseNet121
├── randomImages.py             # Predict 10 random images
├── rename.py                   # Batch-rename dataset images
├── testing.py                  # Single image prediction and visualization
└── ConfusionMatrix.py          # Confusion matrix and classification report
```

## Requirements
* **Python:** 3.7 – 3.10 *(tested with legacy Keras/TensorFlow `.h5` format)*
* **Libraries:** `tensorflow`, `numpy`, `matplotlib`, `scikit-learn`, `seaborn`, `pillow`

## Installation
```bash
git clone [https://github.com/izhanrehan/Vehicle-Type-Classification.git](https://github.com/izhanrehan/Vehicle-Type-Classification.git)
cd Vehicle-Type-Classification
pip install tensorflow numpy matplotlib scikit-learn seaborn pillow
```

## Usage

### 1. Train the Models
Each script loads the dataset, applies data augmentation and class balancing, trains the model, and saves the weights (e.g., `vehicle_classifier_mobilenetv2.h5`).
```bash
python model.py    # MobileNetV2
python model2.py   # ResNet50
python model3.py   # DenseNet121
```

### 2. Predict a Single Image
Update `test_image_path` inside `testing.py`, then run:
```bash
python testing.py
```
Outputs are saved under `prediction/<ModelName>/singleimagetest/`:
* `output.png` — True vs. predicted label visualization
* `confidence_scores.png` — Class probability breakdown

### 3. Test Random Images
Selects 10 random images from the dataset and evaluates them:
```bash
python randomImages.py
```
Outputs are saved under `prediction/<ModelName>/randomimagestest/`:
* `output.png` — Grid of selected images with true and predicted labels
* `confidence_scores.png` — Confidence scores for each sample

### 4. Rename Dataset Images *(Optional)*
Skip this step if you are using the provided dataset as-is.
```bash
python rename.py
```

### 5. Evaluate the Models
Generates a confusion matrix heatmap and classification report for each model:
```bash
python ConfusionMatrix.py
```

## Example Output
```text
True Label: Car
Predicted Label: Car

Confidence Scores:
Bus: 2.34%
Car: 89.45%
Truck: 5.67%
Motorcycle: 2.54%
```

## Confusion Matrices
*(Add your actual saved heatmap image links below, e.g., `![DenseNet Confusion Matrix](path/to/image.png)`)*
* DenseNet121 Confusion Matrix Heatmap
* MobileNetV2 Confusion Matrix Heatmap
* ResNet50 Confusion Matrix Heatmap

## Authors
## Authors
* **Izhan Rehan** — Repository maintenance, documentation, and evaluation pipeline (`ConfusionMatrix.py`, testing scripts)
* **Syed Imran Tirmizi** — Model architecture and transfer learning training (`model.py` – MobileNetV2, `model2.py` – ResNet50)
* **Subhan Akhter** — DenseNet121 implementation and data augmentation pipeline (`model3.py`)
* **Hashir Naveed** — Dataset preparation, preprocessing utilities (`rename.py`), and random image testing (`randomImages.py`)
