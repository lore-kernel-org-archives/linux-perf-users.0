Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.88.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135609;
	b=csbhxMJT3C2vRlFa0WVkQ0452LGFPQjRmOt4FBlTRCqyX8bXow1iY//rzyY50QYnyeP5
	 CatP/oHeelTeRyg1GwHidG0gshGyhzYSjQ+y4NZ3l9uYtKrIzd7YIcanqPLZarL4gZH7K
	 I99UvVYJDgrUZ1B1CdjFX3enxNfTxiyxLL+BTcIzSqP8yTNIu5t59MRZMpHaFPcTtCW8C
	 ES/sBt0GnLhtkpgA6C3IYDJ3cOZ/ZO+YfAdd6htcJPs+HA8lm9sNU4apylSVjeKqIWk9r
	 Mbs2VMbfE+8Gr0FgFIF90BoQKZoXwvjrNST2eFuGxILgv6WJS0wZeTI0+D5pShwHLWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135609;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Date:Subject:
	 Message-Id:Cc:To:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Info-Out:X-JNJ;
	bh=NUHyrLPrbvvim4OShgQSTQ0bafW9y5jN66mvweUyCFA=;
	b=Ju342jSkc0yTSyUo0BZ8d7NaVHVn7O8Dp5/H0+iuxVSfZrOAABQkyaWsaPrH4Jv2Ulj/
	 49DoXhqCXgn3+96jW+6TEuw03VLeUowOPBL7HM192CFt9vGyUtYY3er4qlhmcquLbV2Gg
	 Lr+Jx6kOkQ6xcR4kyEEAEVGhBntkmzTbXhuLOsRD5bDLCi4xiKQvwcaTyih8ElQmeaKyP
	 gTBNVBG+X9ttFlvAxQeDOQg+UEJQkN8vszlOYGav3SwTl4xatDePLe5oAWeBUoSA1L/x0
	 7SPzTWaPzaPveuSiWSHHRTrGuOAthvWUerhdjWAqoBgmTrnzlw4dUdNy7LCmpHSv4Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=bVhlx4Jx;
	arc=none smtp.remote-ip=57.103.88.155
Received: from outbound.ci.icloud.com (ci-2002c-snip4-4.eps.apple.com [57.103.88.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E04606A322
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 14:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E04606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=bVhlx4Jx
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-0 (Postfix) with ESMTPS id 572EB1800324;
	Tue, 01 Dec 2026 14:33:27 +0000 (UTC)
X-ICL-RepId: 01a23206-5c26-74a9-aa79-838df0352f44
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1796135608; x=1827671608; bh=NUHyrLPrbvvim4OShgQSTQ0bafW9y5jN66mvweUyCFA=; h=Content-Type:From:Mime-Version:Date:Subject:Message-Id:To:x-icloud-hme; b=bVhlx4Jx910onRJO5s2wKT9jKXsH4p+ViRPAK8Zocqa/y32Q17EL5cQG0iVmGRxKhGgtoxqVSNBQz8eAHdqRJ+dT5eF2j+FSVd0x4qE5/4YcUpLZd+zQ7nfYMH1iek3t0rVlg50U8cPNtvkOS9GIzPcbmq+qsHDsBG2KGH7oJhvpW8h2+1rqt2pQ1W80YqYCGeMFRM+1L7EtfNgPLmUgto1tjcvNbSUh5ZQ5rU4JEbBjJ3EXKF75AUPN2ZkvQNyrEpxkHu+/ZI7PFaqAKzuiT8olkTa/47QtDMyQjlLnT/Qzuqvv6BTThnH4iMLUCLmmP3C8Zkb14ufWSVp9kts2gg==
Received: from smtpclient.apple (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-0 (Postfix) with ESMTPSA id D7D0E1800846;
	Tue, 01 Dec 2026 14:33:26 +0000 (UTC)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: fiizemanperez02@icloud.com
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Date: Tue, 1 Dec 2026 08:33:14 -0600
Subject: Re: [PATCH v21 06/11] selftests: tracing: Add a basic testcase for wprobe
Message-Id: <AE8DF501-3E68-423A-98FB-D6A9E957E53F@icloud.com>
Cc: alexander.shishkin@linux.intel.com, bp@alien8.de,
 dave.hansen@linux.intel.com, hpa@zytor.com, irogers@google.com,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 mathieu.desnoyers@efficios.com, mingo@kernel.org, peterz@infradead.org,
 rostedt@goodmis.org, tglx@linutronix.de, wangjinchao600@gmail.com,
 x86@kernel.org
To: mhiramat@kernel.org
X-Mailer: iPhone Mail (24B156)
X-Proofpoint-ORIG-GUID: 870drAl2waRkd18-NSAgAIHCsjCp_5fm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfX/vhZPioWSsm/
 7XNYRnF5ODZyCsGXpSzFkK0DM0tKfo8fR/9OOEpGs/8fb+3zS06uTofI2svdfY6/Ui5o7ufDIUH
 +/Ffsv9R7goMzca1vWp7HK0DsvqdEx0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfX8FRPDjRxThW1
 z0H52l0hypmOB+qFgKEp5plpWJgZdOhwlyIMbb95qrOr/RP73R58Ja6ZbJyLkpuKuvPvSjvNvcI
 9Hngai8AANnXuJy366FvCOu0AFAdjOZYxvdEF4gArTDZ8EqAmsECrczZefSgwY8uHAamUqnZ5Vo
 9dbekD5YM1grYX/Pcm7fHJA63mvAgetAl3UFE+lWV5SgMfXg0WKtHPPlNo/Ep0w9PCKFG+GFzT9
 Fg2p2IjiRdgHrnbFtIpEVOZ3OIQH8dOaocxxxzKUxdIWcz5A9/b7fyWASiCKqk1yTqCJdxkB078
 Sivf1ITD7Z41IipO+6zIJbsjtNknHeY0tryPOREAP3DFhap1uHmrmnBSgZrI/s=
X-Proofpoint-GUID: 870drAl2waRkd18-NSAgAIHCsjCp_5fm
X-Authority-Info-Out: v=2.4 cv=PsgG/AM3 c=1 sm=1 tr=0 ts=6b0edab7
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=USEUNg7xlNMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=HxOO8S7qDNDRVQTpMkN7:22 a=6uOZW5gG_GFTgJ11RZm6:22 a=-vFg26Cn2G0S7XMoHJcA:9
 a=QEXdDO2ut3YA:10
X-JNJ: AAAAAAABKLxalMzbhN/siCaxB8iFu3FmymKGUdS9NZuRq7InaMdhbCyMYdUiDYa9DQMfN9
 xPkPKYUGFbTFFKL1nI2Uun8mRM+/IlKOYZmeBeaqjfo8AGoaAbnE0xni/tgSnRW/E2la7P
 u2u2EzQDOHTbsG3TW5aT2GyiHmbLMmrSdNeWOysliOXyPRGVI54jEDjXqWNmMDO1q7+3yW
 2ULTCkP05Kwg7wD/VxGiydGrQE49DnIOqARlO8vleWbW0XbeNc3bDptPkyd5G3qUwnibcj
 XsoAh9CDEFNLMWjJdj0UPIq6iilX35w1wGME2v02C5t2jrkEZ4Uei/mpeTGVTlyZGnR0V+
 DzxVZMguOwXp89PMDfBLAxAdDF53L1N92V2JcRAILrwfLhRSXmvK36gXGY0q3nEj5IPqa4
 0gc7JSzZ6/gi20l+cfPj3JeC81G7zx1BvtodstGfQ9sKaavYha5WAiDJBxXqoQU8z7CZAy
 JS0HV5M49ljqPwzkONFXmXnFthgXDJHu/r72hV65fuMqTHIU+9msRI1acOngul/wMH1muf
 DsuUuifGEhIkU6Y4cSdck1Y+HBbQ7AufHerlCRpnLexTOdRbJwpxZr3plZSoLaDau3G+/Q
 YXSe9Yo0XIzljAIf61jG9fBbDvrRBOzo/5w7bihvKck4mkXyc5+Ky1CowXF/Ib1YP4HPx3
 Dz1FxOZqKbYbXeBumc9umi298AMzRWv3W1+hJg0Lw2pcMSKnaWCyZ6AMK1DDVRDVchJlIz
 jUiQu2CL6v2Lu7DuMW5e65ypzbkFcPruR64hp74L/WxNXwX3nNUv79TvMZ9mQ4fnE7sfI3
 +mnYxM9kLIc+rnf0m2YjMcizztYrsutqMrNM3apGgwToBrS7ex8bYpDzw/wzDh3S83DIku
 30RuvBajAY5jMiU8u1RFToROmUp+2sx5kPnt0qDSmcCuztvE/ZEIGDZSflqS+Rh0TyedY1
 dZ3g4ckrP+8xysVwkktJ8zlDHRKZiddOVxABZCqhB2mVnHLj+2uNPIhyo8nNjiXIgICWFX
 jbGNmQzywNQLyDr7C4H/T1EUavoOZo2vjco9u8Kb8mOq3Zv67+XhNH6D8XKHb39xg8B88p
 ISm4WcG8yATcV8I0YAzwlywRWRu7H++vbFETY3leK4AKD1+rOk2OY3YgMd38ryHXSK0Sa5
 XL6Vm/AF+L4a083wHo9QdHklqE19gNJFqK0q8n2X3uDKHY1F7ogSuqZnqNbBXdXkBGlSAN
 JEOf0MaSF8K9Mf+o9zhDI3gOO4o0ju9VtYiZDiH+5fzP4qMtUxpyIPWlkqZdzZCUzJK5r2
 HaEKs2NNlYkt8SsR32tJcEuvxWLAzcpfA6LbcAaFPEmxDaO291VI8Az+Qsz4tsRB+86PUT
 QV79GeUzK/LndkZBQMdeQJdKtOK2w5MSxH6LnJwsDekszlKJ7u3ieUP2H8q8cmkCfy+pFI
 BEvFcW3D1SuSiFjIjYpNgRkkETp9WL

Gobierno de M=C3=A9xico AULA=20
Enviado desde mi iPhone=
