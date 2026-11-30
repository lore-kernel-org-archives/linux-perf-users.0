Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065044;
	b=I5M7E5Cp6DuW8BGsREf76rGbgOEitoGiqqUxO0Y88wJpoLId7v4cRIQkfNBly6PQt39j
	 K3VOOMPJeShXiMrh/Wo7PdHzSPQZcihpg+YfGFrR2hpGaoYDkAvOqR7pgCZI1TqMQ1m5V
	 zvl4SYFvJJ81Np+VO0KrSY88g2ej8wk4HLJn6N1Mz/meK8IFuWSKMqcfhfKZICcBI/XEB
	 7DLsUlwMonXtR5M9lsfK7BpJUdt5q6PFPhfc6xp3/JmnzlPEDDa+qCEu8/Pd/45o+/emz
	 lEegtpyvzKZJnRyZAnbg70K+AdND1Eza/h17NPLx76g8vMRH7MXacmJsYtPVN9eSCyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065044;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uBJqSJBtZO1vR3yH4C/iODdZrpMC+2G+Bn7vMNTkqAE=;
	b=CWEeOx53FQCM0dyEyabn9WO0EuBN5Zqalj9xYB/q0DGCEgqnx1w6CYk3xDeZVJwTBkKq
	 zVTCx+klh8hJb5NqJGQqtf+lDpvSmrmok4rPRX1jIZCD31Dc1z5YEaQAIRYyk5YTh6lIl
	 +oHlcCGlcd5aOho03qxP904f/NlOR89TgVqN79CsfrNe9P6+le++ZW2+Soqb9G1glVnjO
	 ILe0agzZfaF2gNTN8GdcBp+I6jq7Vcv/noTEMed1v1PXEEubUDfLGzJvinaGmr/2WOXru
	 ZTHexlTJ0E110WHgE3t+XaihAUtF1f19cLbIhi/dCS5AaENnqH9blPrSQ1K+46lLyvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CO+T7WKk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EBF606A320
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 18:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CO+T7WKk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CDF91F008A0;
	Mon, 30 Nov 2026 18:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796065043;
	bh=uBJqSJBtZO1vR3yH4C/iODdZrpMC+2G+Bn7vMNTkqAE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CO+T7WKkaIb9TybogFnPpA76Y/DSiIFBHwnugDmB33EC7FH5mlKG3BqNrcl8upnNN
	 2bgfdYk1T5cToB+Lg+KmCjvFj6uY8ItZHPf/pjJ4wT8XqAYLy7YxktqniPlX57jLUY
	 /hDIhot7RSxZAVSoHpRWAEi2w73AKYPs0w6nTPRAtUwd2g+qG9XP94rs/BTHDUSQ0e
	 jPiMzps6ED5AGHRCn4+6CWzgALvEeRcPFfW6A6bE6A2FbNtZfFs46rjmyqoGi/fgGi
	 tBkBmeY7W/MbC0v1vTJTK0mJw671xZRnKqizQJGEs39SBQQVvc+zwlQod38KHCbzuP
	 XL5inRl/9LMBQ==
Message-ID: <sashiko-outbox-241889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] perf/core: Add PERF_EVENT_STATE_ON to fix
 filtered event enabled time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <8b61be11e09ae7f663253cde769eff5456ebc263.1796063587.git.irogers@google.com>
References: <8b61be11e09ae7f663253cde769eff5456ebc263.1796063587.git.irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 18:57:22 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/8b61be11e09ae7f6632=
53cde769eff5456ebc263.1796063587.git.irogers@google.com
