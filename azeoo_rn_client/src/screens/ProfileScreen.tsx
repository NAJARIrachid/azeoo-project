import React, {useEffect} from 'react';
import {View, Text, StyleSheet, TouchableOpacity} from 'react-native';
import {NativeModules} from 'react-native';
import {useUserStore} from '../store/userStore';

const {FlutterBridgeModule} = NativeModules;

export const ProfileScreen = (): React.JSX.Element => {
  const {userId, loadUserId} = useUserStore();

  useEffect(() => {
    loadUserId();
  }, [loadUserId]);

  const handleOpenProfile = () => {
    if (!userId || userId.trim() === '') {
      alert('Veuillez d\'abord configurer un ID utilisateur dans l\'onglet Configuration');
      return;
    }

    if (FlutterBridgeModule && FlutterBridgeModule.openFlutterProfile) {
      FlutterBridgeModule.openFlutterProfile(userId);
    } else {
      alert('Module Flutter non disponible. Assurez-vous que l\'intégration native est correctement configurée.');
    }
  };

  return (
    <View style={styles.container}>
      <Text style={styles.title}>Profil Utilisateur</Text>
      <Text style={styles.subtitle}>
        Affichez le profil Flutter pour l'utilisateur configuré
      </Text>

      {userId ? (
        <View style={styles.userInfoContainer}>
          <Text style={styles.userInfoLabel}>ID Utilisateur:</Text>
          <Text style={styles.userInfoValue}>{userId}</Text>
        </View>
      ) : (
        <View style={styles.warningContainer}>
          <Text style={styles.warningText}>
            Aucun ID utilisateur configuré
          </Text>
          <Text style={styles.warningSubtext}>
            Allez dans l'onglet Configuration pour définir un ID utilisateur
          </Text>
        </View>
      )}

      <TouchableOpacity
        style={[styles.button, !userId && styles.buttonDisabled]}
        onPress={handleOpenProfile}
        disabled={!userId}>
        <Text style={styles.buttonText}>Ouvrir le profil Flutter</Text>
      </TouchableOpacity>
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    padding: 24,
    backgroundColor: '#f5f5f5',
  },
  title: {
    fontSize: 28,
    fontWeight: 'bold',
    marginBottom: 8,
    color: '#333',
  },
  subtitle: {
    fontSize: 16,
    color: '#666',
    marginBottom: 32,
  },
  userInfoContainer: {
    backgroundColor: '#fff',
    borderRadius: 8,
    padding: 16,
    marginBottom: 24,
    borderWidth: 1,
    borderColor: '#ddd',
  },
  userInfoLabel: {
    fontSize: 14,
    color: '#666',
    marginBottom: 4,
  },
  userInfoValue: {
    fontSize: 18,
    fontWeight: '600',
    color: '#333',
  },
  warningContainer: {
    backgroundColor: '#fff3cd',
    borderRadius: 8,
    padding: 16,
    marginBottom: 24,
    borderWidth: 1,
    borderColor: '#ffc107',
  },
  warningText: {
    fontSize: 16,
    fontWeight: '600',
    color: '#856404',
    marginBottom: 4,
  },
  warningSubtext: {
    fontSize: 14,
    color: '#856404',
  },
  button: {
    backgroundColor: '#007AFF',
    borderRadius: 8,
    padding: 16,
    alignItems: 'center',
    marginTop: 'auto',
  },
  buttonDisabled: {
    backgroundColor: '#ccc',
  },
  buttonText: {
    color: '#fff',
    fontSize: 16,
    fontWeight: '600',
  },
});



