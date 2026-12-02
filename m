Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213789;
	b=uLjt9eZ2COmHy47Q5l4PuczfzJlpJ3DGy5Y3gllpS83+r8pAsAajtWC4gbiVEjPE+H0Z
	 uT6Fqpj4ewiRRRstbwtN7DJWt6Y4MnSgfdxwvYAzAGUz+VENmnO/XqxPgXrxEAcfqppNl
	 Q5Nf3b+cCoQmF0GDso9wN7yXKxXi/h2IOr+oirzeutbIDgd3uRvBGeYrDVbWo0VLm3UaU
	 i49Hy9lo2lre2DA9Vz+7odXClBbS5MOyoXMg7Hyh3HPnRYZuHWgY9NSPBjw8mfgdL33D9
	 m+OtpzTkBHIf5fB/xyWzXMEdXapw9RnJlIYJKroNJOgz07CpgLjvA/f7698Mgz3gvng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213789;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4DoLLCyo5B+dQPLRBWzj7ozR4Y4vJJhyLlvttOQL8aQ=;
	b=k+Xt28FJeoZVoXEPEjuUGc0WxoINLmn/I6MJD2f+mhbuvAtX55O+MQdowNs4yOUBbqk1
	 S7WyxtMGFshSG4t/uSjQd19W1ZWVDz0Led9GCYcgQGlQhH3KIVw3aEtKNREpNHRLb6nht
	 Kcv56KtfAHNfEB7roZEPJYo3g3qaMkUuFUWXesP6xqgwZb7kOT1eqw604Z1UBXefHlkMe
	 JjzJlfdS8IghwBT9I4ZZe7AACb65z9n5X4snNMfuzPjBl98wdqfIz63mW/LLQJHdRSuTR
	 Vuc4dq8pP/LS9t7t1To9ioRkrpFsqa2712Ll9NLvASA7VDsg+uCL0nPfwfw5MW2uY5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrFx4r+Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D16606A32E
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 12:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrFx4r+Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F02091F00A1F;
	Wed,  2 Dec 2026 12:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796213789;
	bh=4DoLLCyo5B+dQPLRBWzj7ozR4Y4vJJhyLlvttOQL8aQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mrFx4r+YMUUMuywKKa/cjXPxvlNapQO85KCApgpqDhhr1Twu5bAPSOv0tCuVJglKH
	 PSw8Rd7I7COg5oQBF/KyEirwCvAdsYshOmuMSNxM/ipLnUzfUc71oH7imgWpc9OlYw
	 ADQOHoTBFftOcnVVu3Wp3BkSY5Yc+yVnEHkO6pk6bBeqSqLR619kbd+RYVsIku9Z97
	 C21Un1rR7LAlHjzoTCwP5COYnBI0f2aNFY1oDYC8X6cmpn9yBJdnzC1JyNIa2aT6Gn
	 i3xWsds1dz5SsFr73gsUjNK+LCcO7gvkDn+Otjtftih4SqWCb1VSN7RV2g6qewoP+Y
	 CkfWSb7Jo5z/Q==
Message-ID: <sashiko-outbox-245683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] perf/core: Fix kernel page size leak and espfix
 hang
Reply-To: sashiko-reviews@lists.linux.dev
To: "JunYoung Lee" <ljyoung04@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202115902.586760-1-ljyoung04@gmail.com>
References: <20261202115902.586760-1-ljyoung04@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 12:16:28 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("perf/core: Don't report a kernel IP for exclude_kern..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202115902.5867=
60-1-ljyoung04@gmail.com
