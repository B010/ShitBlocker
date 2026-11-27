# ShitBlocker para iPhone

App com Instagram e YouTube embutidos (versão web), com Reels e Shorts escondidos e bloqueados.

## Instalar no seu iPhone (precisa de um Mac)
1. No Mac: instale o Xcode (App Store) e o XcodeGen: `brew install xcodegen`
2. `git clone https://github.com/B010/shitblocker && cd shitblocker/ios && xcodegen generate`
3. `open ShitBlocker.xcodeproj`
4. Clique no projeto → target **ShitBlocker** → **Signing & Capabilities** → marque *Automatically manage signing* e escolha seu **Team** (sua conta dev). Se o bundle id já existir, troque `com.b010.shitblocker` por outro.
5. Conecte o iPhone no cabo, escolha ele no topo do Xcode e aperte ▶️.
6. No iPhone: Ajustes → Geral → VPN e Gerenciamento de Dispositivo → confie no seu certificado (se pedir). Ative também o **Modo Desenvolvedor** se o iOS pedir.

Com conta dev paga, o app dura 1 ano. Para instalar sem cabo, dá para mandar pelo **TestFlight** (Product → Archive → Distribute App).

## Dica
Para não fugir para os apps oficiais: apague-os, ou bloqueie em Ajustes → Tempo de Uso → Limites de Apps.
