import * as React from 'react'

import { Body, Container, Head, Heading, Html, Img, Link, Preview, Section, Text } from '@react-email/components'

interface RecoveryEmailProps {
  siteName: string
  siteUrl: string
  recipient: string
  token: string
}

const LOGO = 'https://biblelight-app.lovable.app/icon-192.png'

export const RecoveryEmail = ({ siteName, siteUrl, recipient, token }: RecoveryEmailProps) => (
  <Html lang="fr" dir="ltr">
    <Head />
    <Preview>Votre code de réinitialisation {siteName} : {token}</Preview>
    <Body style={main}>
      <Container style={container}>
        <Section style={header}>
          <Img src={LOGO} width="72" height="72" alt="Bible Light" style={{ margin: '0 auto' }} />
          <Text style={tagline}>LA PAROLE QUI ÉCLAIRE</Text>
        </Section>
        <Section style={card}>
          <Heading style={h1}>Nouveau mot de passe</Heading>
          <Text style={text}>
            Bonjour, utilisez ce code pour choisir un nouveau mot de passe sur votre compte{' '}
            <Link href={siteUrl} style={link}>{siteName}</Link> ({recipient}) :
          </Text>
          <Section style={codeBox}>
            <Text style={code}>{token}</Text>
          </Section>
          <Text style={text}>Ce code est valable pendant une durée limitée. Ne le partagez avec personne.</Text>
          <Text style={warn}>
            BIBLE LIGHT ne vous demandera jamais votre code ou votre mot de passe par téléphone ou par message.
            Si vous n'êtes pas à l'origine de cette demande, ignorez cet e-mail.
          </Text>
        </Section>
        <Text style={footer}>© 2026 BIBLE LIGHT — La Parole qui éclaire</Text>
      </Container>
    </Body>
  </Html>
)

export default RecoveryEmail

const main = { backgroundColor: '#ffffff', fontFamily: 'Georgia, Arial, sans-serif' }
const container = { maxWidth: '520px', margin: '0 auto', padding: '24px 16px' }
const header = { backgroundColor: '#0f1d3a', borderRadius: '12px 12px 0 0', padding: '24px', textAlign: 'center' as const }
const tagline = { color: '#d4af37', fontSize: '11px', letterSpacing: '3px', margin: '10px 0 0' }
const card = { border: '1px solid #e8e2d0', borderTop: 'none', borderRadius: '0 0 12px 12px', padding: '28px 24px', backgroundColor: '#fffdf7' }
const h1 = { fontSize: '22px', fontWeight: 'bold' as const, color: '#0f1d3a', margin: '0 0 16px' }
const text = { fontSize: '14px', color: '#3d4458', lineHeight: '1.6', margin: '0 0 18px' }
const link = { color: '#b8912a', textDecoration: 'underline' }
const codeBox = { border: '2px solid #d4af37', borderRadius: '10px', backgroundColor: '#ffffff', margin: '8px 0 20px', textAlign: 'center' as const }
const code = { fontSize: '34px', fontWeight: 'bold' as const, letterSpacing: '10px', color: '#0f1d3a', margin: '14px 0', fontFamily: 'Courier New, monospace' }
const warn = { fontSize: '12px', color: '#7a6a3a', backgroundColor: '#fbf4dc', borderRadius: '8px', padding: '12px', lineHeight: '1.5', margin: '0' }
const footer = { fontSize: '12px', color: '#999999', textAlign: 'center' as const, margin: '20px 0 0' }
