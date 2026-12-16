Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452074;
	b=qHZRwMpJP6xiXBn3Am+L5eZxz2MlTQTmk/EpE6DHNV0OcSE+Q9MsFPLk4b0dfu9xkJSD
	 fFZ+/aZginMHkPNaoi0yYYjSaM7c6yjWVzDJRk2lvTyoxiLrkeqDFUXeAL4YyITY1UefN
	 bRrMFtflRZZgS3e//2vG3YjvnDCa1kUBZjgypXWpA/FV2UFZqx+8yuGbn3dknoKEOEF95
	 OsLunA0VZWZXi5ysI6nqY30sK19ZeQcmPmbqx52WVVHpQHWnjgJw2xhxGC9Ls3Pa99EEa
	 ZzFlnrOGhbzbc83dvJ+B+3lEZvsm+jMecj8kBh4AHkZqDmfZFieRYXTu+jmxTSW83oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452074;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dkKhQXTCqxS/Xa34+XvoXMmLwRDNBkLRL/pYtsTW2tA=;
	b=3JkKtXLGQWVan28E3uQYIplBYZ573zJT66je/ax51oSpI6k8FNJCx7aSbWi+itIGL9ca
	 AYQIJBoaO9B2xkFZKUSrz2r1/aKfUDbL2N/0LKRhfZDEEdHELE5hUKPfqyeD5ZBfIVZt+
	 SaxLFNcyjC/FlmG1awFhOVQ9aUcU1ge7ZEczgbUK7fyYyJaVqwWg8zKirWrpH6VRnbR4x
	 +e589VAZzxIt4duy1/VeXIaC3tazJbWivtC70Bsi2G8TrrvtVLgRZ6dCu2CEaXKnJ+Sf7
	 zeO6semBY1U0OidqvWmtXteQ8qnz1v6pyQ1MmuKFvw7BEeyk8zVklKki4e/lIqKvcpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPm3btcK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE97606A693
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 20:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPm3btcK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 900A61F00936;
	Wed, 16 Dec 2026 20:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452073;
	bh=dkKhQXTCqxS/Xa34+XvoXMmLwRDNBkLRL/pYtsTW2tA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UPm3btcKBTQTu6Pn5lB2uPRJANBCtusVGYuxW5cg8rXKesKqsmHl2Q+3PRde+3wdB
	 mK8SwxRO44uFCbTne2Liq+R8LsE2Vx8alW3ky93HoORSQdh1aMVm9Bu+ywXDHoSc5Y
	 ecjhSBocV7c+udcg3eoSV/DoTCUVkXijr+/OS2UA11a2pelt7Ih1U7hWywFPgzsxHe
	 lr/PSLR/tnf+f/E03+CvPe+Zo0M5bIdVYPsGRHpG11cja36JkUjsSiVn4AYjXUpUrc
	 Ct7Yfi5NWbWZXc18yrNiYhPSnQ8BduPqL2LM6hmplou5OummBJdmHh/wvfRjQtSQnf
	 0Mb6d73TUWpDA==
Message-ID: <sashiko-outbox-273809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v28 0/3] perf stat: Refuse a group mixing tool and
 kernel events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216195829.2632064-1-takano32@gmail.com>
References: <20261216095200.2230078-1-takano32@gmail.com>
 <20261216195829.2632064-1-takano32@gmail.com>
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
Date: Wed, 16 Dec 2026 20:14:33 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("perf evsel: Handle a group leader without a descriptor"): 4
  potential issues (4 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216195829.2632=
064-1-takano32@gmail.com
