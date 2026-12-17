/**
 * file open method options
 *
 * @since 1.0.0
 */
export interface FileOpenerOptions {
  /**
   * file path
   *
   * @since 1.0.0
   */
  filePath: string;
  /**
   * MIME type (optional)
   *
   * @since 1.0.0
   */
  contentType?: string;
  /**
   * Defaults to true. Android opens the default viewer or shows the system chooser.
   * Set false to request the chooser even when a default viewer exists.
   * On iOS, true resolves after the preview closes and false resolves when the menu opens.
   * Dismiss the current preview or menu before opening another file on iOS.
   *
   * @since 1.0.0
   */
  openWithDefault?: boolean;
  /**
   * (iOS only; iPad only) Position to anchor the chooser (ShareSheet) menu in the view (optional)
   * Please note that this is applicable only when the application runs on iPad and when
   * openWithDefault is false, otherwise this is ignored
   *
   * @since 1.0.3
   */
  chooserPosition?: {
    x: number;
    y: number;
  };
}

export interface FileOpenerPlugin {
  /**
   * Method to open a file.
   *
   * @since 1.0.0
   */
  open(options: FileOpenerOptions): Promise<void>;
}
