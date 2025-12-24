import numpy as np
from scipy.optimize import bisect

# 固定模板
def F_W(x): return -0.26 * x**2 + 6.24 * x - 27.81
def F_W2(x): return -0.62 * x**2 + 7.70 * x - 17.35

# 中间模板生成
def F_kW(k):
    H_k = 38 + 28 * (k - 1)
    dH_k = 18 + 16 * (k - 1)
    sqrt_term = np.sqrt(H_k * (H_k - dH_k))
    kW = k * 21
    
    k1 = (-(2*H_k - dH_k) - 2*sqrt_term) / (kW)**2
    k2 = (2 / kW) * (H_k + sqrt_term)
    k3 = -(H_k + dH_k + sqrt_term) / 3
    return lambda x: k1*x**2 + k2*x + k3

# 相关系数计算
def correlation_coef(vec1, vec2):
    cov = np.cov(vec1, vec2)[0, 1]
    std1, std2 = np.std(vec1), np.std(vec2)
    return cov / (std1 * std2)

# 定义方程
def equation(k):
    x = np.linspace(0, 21, 1000)
    kW = k * 21
    
    f_kW = F_kW(k)(x)
    f_W = F_W(x)
    f_W2 = F_W2(x)
    
    # 截取有效区间
    idx_kW = x <= kW
    idx_W2 = x <= min(kW, 11)
    
    r1 = correlation_coef(f_W[idx_kW], f_kW[idx_kW])
    r2 = correlation_coef(f_W2[idx_W2], f_kW[idx_kW])
    return r1 - r2

# 二分法求解
k_star = bisect(equation, 0.5, 1, xtol=1e-3)
print(f"临界比例 k* = {k_star:.3f}")