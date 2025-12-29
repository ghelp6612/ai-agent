

import { useState } from 'react';
import { StatusBar, StyleSheet, useColorScheme, 
  View, Text, TextInput, ScrollView, Image, 
  Button,
  Alert} from 'react-native';
import {
  SafeAreaProvider,
  useSafeAreaInsets,
} from 'react-native-safe-area-context';
import { GlassButton } from './src/ui/button/GlassButton';

function App() {
  const isDarkMode = useColorScheme() === 'dark';

  return (
    <SafeAreaProvider>
      <StatusBar barStyle={isDarkMode ? 'light-content' : 'dark-content'} />
      <AppContent />
    </SafeAreaProvider>
  );
}

function AppContent() {
  const onPress = () => {
    Alert.alert('You tapped the button!');
  };
  

  return (
    <View style={styles.container}>
    <GlassButton titleText='test'/>
  </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    justifyContent: 'center',
  },
  buttonContainer: {
    margin: 20,
  },
  alternativeLayoutButtonContainer: {
    margin: 20,
    flexDirection: 'row',
    justifyContent: 'space-between',
  },
});


export default App;
