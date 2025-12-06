import React, {useState, useEffect} from 'react';
import {
  View,
  Text,
  TextInput,
  StyleSheet,
  TouchableOpacity,
  Alert,
} from 'react-native';
import {useUserStore} from '../store/userStore';

export const UserInputScreen = (): React.JSX.Element => {
  const [inputValue, setInputValue] = useState('');
  const {userId, setUserId, loadUserId} = useUserStore();

  useEffect(() => {
    loadUserId();
  }, [loadUserId]);

  useEffect(() => {
    if (userId) {
      setInputValue(userId);
    }
  }, [userId]);

  const handleSave = async () => {
    if (!inputValue.trim()) {
      Alert.alert('Erreur', 'Veuillez saisir un ID utilisateur');
      return;
    }

    await setUserId(inputValue.trim());
    Alert.alert('Succès', `ID utilisateur sauvegardé: ${inputValue.trim()}`);
  };

  return (
    <View style={styles.container}>
      <Text style={styles.title}>Configuration</Text>
      <Text style={styles.subtitle}>Saisissez l'ID utilisateur</Text>

      <TextInput
        style={styles.input}
        placeholder="Ex: 1, 3, etc."
        value={inputValue}
        onChangeText={setInputValue}
        keyboardType="numeric"
        autoCapitalize="none"
        autoCorrect={false}
      />

      <TouchableOpacity style={styles.button} onPress={handleSave}>
        <Text style={styles.buttonText}>Enregistrer</Text>
      </TouchableOpacity>

      {userId && (
        <View style={styles.infoContainer}>
          <Text style={styles.infoText}>ID actuel: {userId}</Text>
        </View>
      )}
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
  input: {
    backgroundColor: '#fff',
    borderRadius: 8,
    padding: 16,
    fontSize: 16,
    borderWidth: 1,
    borderColor: '#ddd',
    marginBottom: 24,
  },
  button: {
    backgroundColor: '#007AFF',
    borderRadius: 8,
    padding: 16,
    alignItems: 'center',
  },
  buttonText: {
    color: '#fff',
    fontSize: 16,
    fontWeight: '600',
  },
  infoContainer: {
    marginTop: 24,
    padding: 16,
    backgroundColor: '#e3f2fd',
    borderRadius: 8,
  },
  infoText: {
    color: '#1976d2',
    fontSize: 14,
  },
});



