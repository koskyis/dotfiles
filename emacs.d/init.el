;; == sec. font ==
;; 日本語設定
(set-face-attribute 'default nil
                    :family "HackGen Console NF"
                    :height 140)

(set-fontset-font t 'japanese-jisx0208
                  (font-spec :family "Hiragino Sans"))

;; == sec. keys ==
;; バックスペースは"C-h"に変更
(global-set-key (kbd "C-h") 'delete-backward-char)
;; CommandキーをMetaに
(setq mac-command-modifier 'meta)
;; OptionキーをSuperに
(setq mac-option-modifier 'super)

;; == sec. etc ==
;; ツールバーOFF
(tool-bar-mode -1)
;; オートセーブファイルを作らない
(setq auto-save-default nil)
;; バックアップファイルを作らない
(setq make-backup-files nil)
;; 2秒アイドルで自動保存
(run-with-idle-timer
 2 t
 (lambda ()
   (when (and (buffer-file-name)
              (buffer-modified-p))
     (save-buffer))))
;; フォーカスを失ったら保存
(add-hook 'focus-out-hook #'save-buffer)

;; == sec. package ==
;; パッケージ初期化
(require 'package)
(setq package-archives
      '(("gnu"   . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa" . "https://melpa.org/packages/")))
(package-initialize)

;; use-package有効化
(require 'use-package)
(setq use-package-always-ensure t)

;; Vertico主流セット
;; - vertico: 候補一覧UI
;; - orderless: 絞り込み（スペース区切りAND）
;; - marginalia: 注釈（関数の種別やファイル情報など）
;; - consult: “強い検索コマンド” を追加
;; - embark + embark-consult: 候補に対するアクション（「開く」「コピー」「別ウィンドウで」等）
;; - savehist: 履歴を保存（体感かなり効く）

;; ---- history ----
(use-package savehist
  :init (savehist-mode))

;; ---- completion UI ----
(use-package vertico
  :init (vertico-mode)
  :custom (vertico-cycle t)) ; 末尾でループ

;; ---- matching ----
(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides '((file (styles partial-completion)))))

;; ---- annotations ----
(use-package marginalia
  :init (marginalia-mode))

;; ---- consult (search/navigation) ----
(use-package consult
  :bind (("C-s" . consult-line)         ; バッファ内検索（置換元：helm-swoop系）
         ("C-x b" . consult-buffer)     ; バッファ切替（置換元：helm-mini系）
         ("M-y" . consult-yank-pop)     ; kill-ring
         ("C-c g" . consult-ripgrep)))  ; プロジェクト検索（rg必要）

;; ---- actions ----
(use-package embark
  :bind (("C-." . embark-act)           ; “これに何する？” メニュー
         ("C-;" . embark-dwim))
  :init
  (setq prefix-help-command #'embark-prefix-help-command))

(use-package embark-consult
  :ensure t
  :after (embark consult))

;; MEMO
;; M-x eval-buffer 現在のバッファを評価
;; M-x eval-region リージョンのみ評価

