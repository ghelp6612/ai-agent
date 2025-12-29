import React from 'react';
import { Platform, requireNativeComponent, ViewProps } from 'react-native';

type Props = ViewProps & {
  titleText: string;
  variant?: 'glass' | 'prominent' | 'clear' | 'prominentClear';
  disabled?: boolean;
  onGlassPress?: () => void;
};

const NativeGlassButton = requireNativeComponent<Props>('RNGlassButton');

export function GlassButton(props: Props) {
  if (Platform.OS !== 'ios') return null; 
  return <NativeGlassButton {...props} />;
}
