import React from 'react';
import {Text} from 'react-native';
import {createBottomTabNavigator} from '@react-navigation/bottom-tabs';
import {UserInputScreen} from '../screens/UserInputScreen';
import {ProfileScreen} from '../screens/ProfileScreen';

const Tab = createBottomTabNavigator();

export const AppNavigator = (): React.JSX.Element => {
  return (
    <Tab.Navigator
      screenOptions={{
        tabBarActiveTintColor: '#007AFF',
        tabBarInactiveTintColor: '#666',
        headerShown: false,
        tabBarStyle: {
          paddingBottom: 5,
          paddingTop: 5,
          height: 60,
        },
      }}>
      <Tab.Screen
        name="Configuration"
        component={UserInputScreen}
        options={{
          tabBarIcon: ({color}) => (
            <TabIcon name="settings" color={color} />
          ),
        }}
      />
      <Tab.Screen
        name="Profil"
        component={ProfileScreen}
        options={{
          tabBarIcon: ({color}) => (
            <TabIcon name="person" color={color} />
          ),
        }}
      />
    </Tab.Navigator>
  );
};

const TabIcon = ({name, color}: {name: string; color: string}) => {
  const iconMap: {[key: string]: string} = {
    settings: '⚙️',
    person: '👤',
  };
  
  return (
    <Text style={{fontSize: 24}}>
      {iconMap[name] || '•'}
    </Text>
  );
};

