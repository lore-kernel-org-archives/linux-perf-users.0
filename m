Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735013;
	b=clTRPbbmOkrJeoh9LJ30B7B+D6fpWhi+skwCfGcuVWN/r6EUXONmRTzZfZM0WCTx020Z
	 d9bssCLhWXA/JMO5y5lXwsU5x0uhGqWPNeJ2tnCYJi+HUbGmYjKg0p3+iDjAcOkQHQqbc
	 kh44qUztRhF/tfGJDZcL+qFdV/5vjv3aw1ChtUIoLFBePC5JldIlS+YPVGht69fY0Wjqr
	 AgIEIgisMc7EkygphHaFrBJm79N/u2V5ljSY79EJqSV3PhbIoJnaklrOtXvZpt7lenv/T
	 i1EFvmzCqYY2iRjsH2quXLOVoMXv3oTX1cn1aDGriMJL5xn6a4zNjS5PYSKK+UhFe+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735013;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rLr7WnupT7Gf0HOXbkIMnIJfv4zuRy6ieOmSttNtRs0=;
	b=irDNrUW+8F0yN56dIYqFx8cebMRjaL1P6KN9OYVm3OCSMhglyxipG0RULyXsN/DpiIol
	 sixH+BiZi6wwhGsPX0aaRdtumAtjbOhyvkA3NMQG+Q6rh0saRvkCZID+WKwVy0d81jelZ
	 O0PqTUh/LQHJDqeEarDAYcXG0XocffKu1FhN9hmePaPHNgk7cPKe0BJ7dGP7lEpARxfwK
	 GWgN0q2XKNq9t6nNlDFa2kW25PAQCbnXat9yrEC+kgV1VsDptyQvr9R/+Af9xfYXd8Z3F
	 aOpBnM2rw8/SUSOXdjdGCcIC1M7sjM6GAJrC/g2Pn5/LBXMAZV4B5dbP3ZOzR+5qbQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k76q20f1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A79606A31A
	for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 02:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k76q20f1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076BE1F000D9;
	Sun, 20 Dec 2026 02:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797735013;
	bh=rLr7WnupT7Gf0HOXbkIMnIJfv4zuRy6ieOmSttNtRs0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=k76q20f1jgMbvugQ34VZSCh0vIhK5p7F3YkSwTyNlL4AqG4hCn1xmWSCEDFB7IweG
	 A3wv/IjRTI9MrQEbcFA0i2KZx3vA4vh9GLb/4w99C7Hlzf2aVbcE7X4fPeG65T7zhH
	 Tea8HOzb79m24srBrQSjs4sVYT5RS3JPVMePGpw+NSIcCmhgxTxVMCdlKuz+qZkQh8
	 GYCFntk07VBdg4zYv8NthpxWoHjiDo+33NbAky/lA7I6qTrVEOKFmtCwdeMlw5Ab0H
	 7VRzVY5mQRS0TznjtRdC3m8LgjWVNMh9Sgw5Wocx6JFpAq2WyMffSvT5DaUL3TH/lC
	 2dTpEAypNX/Qw==
Message-ID: <sashiko-outbox-280047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v34 0/3] perf stat: Refuse a group mixing tool and
 kernel events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261220023633.4103163-1-takano32@gmail.com>
References: <20261219130337.3527051-1-takano32@gmail.com>
 <20261220023633.4103163-1-takano32@gmail.com>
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
Date: Sun, 20 Dec 2026 02:50:12 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220023633.4103=
163-1-takano32@gmail.com
