Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346446;
	b=w8G5A4z689U1SwS9bqDyfAOEflUxY1T2d5yGO/rSEU04Glyd/MwWQXyPpfN/JI6Cgjsg
	 X1yk2NiaybYqTqr1yP/t1QNi4VpBbsvM4e8raM7t2QkeIBoAAm0h6mIEfFGRkdI9wxpn1
	 8tZAHInY+rq5998JrVvVw7TW0QPir1gptJLBSa+kywb8fR0Cek2eSnbMeVaCn0YIHlAHU
	 UzBxgBCyucu8EykxzjmSZfon+13Q9qNLnbEv5cRnaGAW9F477QEnt5YEjVYglH7mINU+i
	 JDJARKI6N/QyCZsfQhFj5bqvDf7+iWdJRsM47PB0E5WR+SDd6/W/mqp4Ol04ZL2/8Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=JonohEOGzyem0TMtFo7O2qalwxwrDA3+8yEItLNUCoY=;
	b=ZW5CH3HF3MSEgZXVjN/zscqT2I6RtjZyK/CB5BegxIhS0ToH2EAsIQb+v6VGzcNDtEhR
	 X1VoiO1kxnNtO9LKpUsLwbHL6jrlDPFgTPlfaHl7NBcPYOw9yX6W2U4GqfyCSFM5nH6Oh
	 ECLHK59dhmK3K+BtFQliXL/Ayc1UBiDpD/aEJmIfkrsrQRKo2pGdm6g62uLOscMSKEMdh
	 jfXO3lgm/aB773Ch/N8ibumtVlPQyTmVIfbGWQ+wS7zz4I4YZXd8oQOB4XklU/ITFjHS6
	 SdiZiRYftOr01nUAqQASJRwWNjMCGqC57uSzAp9/hLlITPCzJKnzERlF4NlEXe8pXEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdIx996U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D65606A322
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 01:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdIx996U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCF211F000CE;
	Fri,  4 Dec 2026 01:07:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796346446;
	bh=JonohEOGzyem0TMtFo7O2qalwxwrDA3+8yEItLNUCoY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mdIx996UsdAILS3hBwGqfDLwcLht0EIEeIJ1/uS+6lRF7B9rHznMWTOUIO4O6WC6r
	 brqsz4kkpH7n2ebUOQyuVYkDbTh0YQrdGSbQG04XFLfqSij6WbtmMtQW8Q5Fk1ysh8
	 NhQpTBg5IC6SV9Lad0VHPzzQwM2i29tv2nypXLnd1ksdAoJZ8Z6j6GapQ4dmN5VA1M
	 3y+j/5mlqcv4jhyQtMLgJ66m/qSO3JYDl9Druoda+JIue224LR96nT0eZKJxap1GtF
	 a6jcjyM3nW8zp+tRuWRjzhbtIW1eS/HU31DwbvgbX5n/Y7gZL7hGVxf/SzPBroAA9c
	 7CuVFZYEI7ovw==
Message-ID: <sashiko-outbox-248875@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/9] arm64: phytium: add minimal PE2204 SoC and
 Phytium Pi V2.1 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harry Bit" <idleassetsd@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 01:07:25 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 9-patch series:

- Patches 1-8: no issues found.
- Patch 9: skipped (not reviewed).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204005905.2974=
0-1-idleassetsd@gmail.com
