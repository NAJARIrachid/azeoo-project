import {create} from 'zustand';
import AsyncStorage from '@react-native-async-storage/async-storage';

interface UserStore {
  userId: string | null;
  setUserId: (userId: string) => Promise<void>;
  loadUserId: () => Promise<void>;
}

const USER_ID_KEY = 'azeoo_user_id';

export const useUserStore = create<UserStore>((set) => ({
  userId: null,
  
  setUserId: async (userId: string) => {
    try {
      await AsyncStorage.setItem(USER_ID_KEY, userId);
      set({userId});
    } catch (error) {
      console.error('Error saving userId:', error);
    }
  },
  
  loadUserId: async () => {
    try {
      const userId = await AsyncStorage.getItem(USER_ID_KEY);
      set({userId});
    } catch (error) {
      console.error('Error loading userId:', error);
    }
  },
}));



