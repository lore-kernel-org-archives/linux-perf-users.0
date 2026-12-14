Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280250;
	b=Glvt9uv1aEL/p+sD6OUhXLQy8EH0BlOP7176m27KR64BCyLWEwREJGe7NttPcTAgFbLK
	 jMvtBzLkUbHRZ02MgXLIcCua82GF4DIjtyhIehGStOPCXVT4QzU20Mv3DCagSu4mqcipd
	 OpuNxygpub3Dlr8z1+qgxpcyYDk3dCx7X+w/irLiBJAngLjnjF8BqhzNS9SyCnN1kJKky
	 X2qB9wN71sF+00U1LBFO9WhwYDXBs+JI0TaOSLEx/OSstcvwijf6n0N7zc/9M7+ph6mxg
	 eAUtNpQjfp9TfZDmIaNZaVnVjWAFxWwyVX+c1kypLaQY+yehFLE1j/Z8MruyoSr4pVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280250;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ybITlUQOb08q3Zrhm9paglG88Twm8Z4jv/rNk/xnTdk=;
	b=bRuIid/RooMbgZzDRyN76Lcc3E4DTbFtWLpm89xAmGOD726c7U3ghbknb2I6xXl7aq2E
	 8hQ7iGiXQ9gnB7U9sOmEpxV9RwuZWClxEHV5IBwJnJRtHlVx44XwufIccEd1CQ20PMIiI
	 CiHZ/tTrF8MClu8n+3KqBNv7qUsdMbqEaJE2Ad/dwDNlN9JA30G/5YWXXeXPG5nYSLN5W
	 k4lnLb/XeggFqgARdDKrMnw6QVVls4H0MHKQB5vybQqsbxj3HPSEp1XuW9VLJGO+xBn7j
	 Y0icmu9Qw1Mt34WMfZWiLKwAhJGFihFq/ACs+d/OtrDPGwqgdoKekP5UD47P6OJ4M6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsuQYVva;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0716606A327
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 20:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsuQYVva
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 558ED1F01568;
	Mon, 14 Dec 2026 20:30:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280250;
	bh=ybITlUQOb08q3Zrhm9paglG88Twm8Z4jv/rNk/xnTdk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GsuQYVvaZJmGaIKBBUbiooLyyIaTexqiU48/jECgsmcLTwqFSHZzIeG1lBAPou+fE
	 bMyWXvhKjKYROUrJTJiHm7/xKbx/BVLPziA9skG93J+k6Z6P0xQ25c+84QgIq/65B6
	 SJLt/uT7xLiZ5+RqhS1v4PMVBbQykTsflZKaotw8wd7PJbX9DjyySocVNUEu4XWrSr
	 +5/GrEmEaVRZUfDTRXboEqFg8px+tCOe2HkLnVDqDND7gmFWKgGCW2dOvhdWRIG+Ev
	 hyMVxl99Usg6mJO+SMNzC/W7eqRN3bWvdA3LC6OsPWVbT4HfpEneqw7m1RgXBt/BqI
	 vpkk3VaRbeYtQ==
Message-ID: <sashiko-outbox-269437@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 0/3] Fix duplicate caller frame in arm64
 stack traces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrii Nakryiko" <andrii@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214202049.2647021-1-andrii@kernel.org>
References: <20261214202049.2647021-1-andrii@kernel.org>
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
Date: Mon, 14 Dec 2026 20:30:49 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214202049.2647=
021-1-andrii@kernel.org
