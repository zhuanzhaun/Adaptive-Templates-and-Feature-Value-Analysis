import cv2
import numpy as np
import matplotlib.pyplot as plt
def single_scale_gaussian(image, sigma=1.0):
    """单尺度高斯滤波"""
    return cv2.GaussianBlur(image, (0, 0), sigma)
def multi_scale_gaussian(image, sigmas=[1.0, 2.0, 4.0]):
    """多尺度高斯滤波"""
    results = []
    for sigma in sigmas:
        blurred = cv2.GaussianBlur(image, (0, 0), sigma)
        results.append(blurred)
    return results
def canny_edge_detection(image, low_threshold=50, high_threshold=150):
    """Canny边缘检测"""
    return cv2.Canny(image, low_threshold, high_threshold)
def otsu_threshold(image):
    """OTSU阈值分割"""
    _, thresh = cv2.threshold(image, 0, 255, cv2.THRESH_BINARY + cv2.THRESH_OTSU)
    return thresh
def main():
    # 读取图像（替换为你的图像路径）
    img_path = 'crack.jpg'
    original = cv2.imread(img_path, cv2.IMREAD_GRAYSCALE)
    
    if original is None:
        print("错误：无法读取图像")
        return
    # 单尺度高斯滤波
    single_gauss = single_scale_gaussian(original, sigma=1.5)
    
    # 多尺度高斯滤波
    multi_gauss = multi_scale_gaussian(original, sigmas=[1.0, 2.0, 4.0])
    
    # Canny边缘检测
    edges = canny_edge_detection(original)
    
    # OTSU阈值分割
    otsu_binary = otsu_threshold(original)
    
if __name__ == "__main__":
    main()