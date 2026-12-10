Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916976;
	b=Vkj3xacVgU9A8GGVwfPa+/xkgugf5Cg6S1v9EqBo2pNCwBtGi1+xO38Gc2rlHLutMdQE
	 bAoTHCzyzPnqHJI0cHpb+5wBiGtwROMW0OdEX8wXpq3BPd0GCcJKZHi1e8IqUxj06wu20
	 4QuQ5o6j2Ip5R+uzZxV8uU03jMYFbaLEU1k2OqPV4gSKCKQCcCrJz/5WpkLVpDDpS27hQ
	 96XdAAV2By8k6BvhhohN1hlhhpHv5HGf2S8NGouHCLdpX37hjJKWxWP936MWUr4hZ3fFc
	 vyb9BezQUiKv5wKjvuyOP6m6Bzrne7x3wD6i+bCVwCheIfoimowlukeXPf5XWlmGo1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916976;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SzWbN83131lAvF8ky1MFMvEJ7wNMqQh9e0hWTOZnCcc=;
	b=vW/QTg/QXQDFKtLG4iJrt/BC1HZOVHFWiMnRFCpX6+Ir6IHP9WuHedqKmKBhgNDIsmZf
	 yr459s7+ZzX8JsEK7Lk2xtWn4yTXyr+9fvV6wg4r9IG9zs6OK7pLdEMbBNSRDm0e7ezVJ
	 gk70xS8cFjpcRrC+gKojuiRGlaTWrzp127UZsJE8KFElJ9olJtTQr7nLwGutZSinrC5Od
	 x4iih9RkZ6JWxGjwmI7VSM674rwy0oCNY5WaCzbJBg3Pm4ZSpQ6iLf1OdJIC2uYo88euF
	 zV9TyCJxDCfhk9X0Ve2+QtJhy53rx54bYVbD4s/aY6/BZRkLRdmFQFMVLw0DmGOsNFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSxzTBgy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F068E606A32D
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSxzTBgy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD2911F00936;
	Thu, 10 Dec 2026 15:36:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916975;
	bh=SzWbN83131lAvF8ky1MFMvEJ7wNMqQh9e0hWTOZnCcc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gSxzTBgyFuxnXTqJXeOvn7DziM39R1wE0Q0o+/iTyM6VvvPRoNReBTDPY/hQhUL0Q
	 LElizRXkfUfeqbguq1zDF3JBcJJFQQkWKAFdw2jXJE8a5t6kVagV0/yMPyjTYXsXtZ
	 UGehfLEnlrPRQkNDvt8k86+fsGfY4yA0T9xq+xljA1fsrBIEQthgH6sjBnfDFPrnUX
	 9RhCzkuG3uHStJ5cEZxzVJdr/Tyt0xXmV/tBSofOt3rqsZFsWKq1aNDb9Zzxa9iwQ4
	 cyKVhRkk6qs+Q3YUynOpxyIDe2CSCJxC1BM6Vtb2BYtKcU+CXX3JMCUQYuisAjUgY1
	 eKIOG5QwmR4cA==
Message-ID: <sashiko-outbox-261478@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/9] arm64: phytium: add minimal PE2204 SoC and
 Phytium Pi V2.1 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harry Bit" <idleassetsd@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:36:15 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1-8: no issues found.
- Patch 9: skipped (not reviewed).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210152731.9507=
0-1-idleassetsd@gmail.com
