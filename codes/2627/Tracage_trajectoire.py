
import numpy as np
import matplotlib.pyplot as plt

# Lecture des donnees
data = np.loadtxt( r"C:\Users\Chaabelasri ziyad\OneDrive\Desktop\Projectile\data.txt")

# Extraction des colonnes
x = data[:, 0]
y = data[:, 1]

# Trace de la courbe
#plt.figure(figsize=(8, 5))
plt.plot(x, y, 'o-', linewidth=2)

# Habillage du graphique
"""
plt.xlabel("x")
plt.ylabel("y")
plt.title("Evolution de y en fonction de x")
plt.grid(True)
"""
# Affichage
plt.show()
