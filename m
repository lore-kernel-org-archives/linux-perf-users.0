Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056768;
	b=D8f+CQu/8Ll2sgR4kriSDLFEvkS4LXDGqz9TI/HwrSTZtB0n9avSU3z4oyXJbi67+ic+
	 eI0ymfngRL5Z80x4tCqqvheb/BBX/QPjQ0rv7MU9BVXTnKr6EWVQ6oyQ8W1f/y8yrej1o
	 OwOcTQcwPdjwRC3IZbcG3wCWFXopuks1yMxDHj2cdMlNL9BmHap8Ponpu1tA4Fw33FulT
	 z68X9Mm0ty5I5krbyw6vhkTYWVxN19v2LlgHdI6bcxCurFtYVBvSBJ2E2m5RaS5478Efs
	 4LSzZ09PKczDf5IXBt/PJ5TdHkwu5xEsAcB2cRVDTATmsJ+snIIWgc3Len3o3o5KFCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056768;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fQPFo2fLeujrQCE1qqns6Ve3riRSHM9AvTwdSNVNsSI=;
	b=eUO0bGRaav3uZEiN4pQMlgRBF3HDZWatEYlCQXtigRr32Ly3vyzpiyUIMTvkpnUcOGqd
	 vHT2RS4IAcffapM1tr+ELXHV3yc96ekXGtZBDkWuNfgMNLsTo4lUmOYpTGPvBBYB0IS69
	 TMxqylPVht4XBWR7llYylYMfyOZsrmgacbjVAwhu5MnY0WgPVExrTKtrzkgnxHeKgNszm
	 M6q3xdAv64TFUIOWfrhFELl+NxUV+m1uhIcp+2vRWlUxqJS91l17jT4Ntc82mBzcdT76K
	 QYNWk+W4EHzyV/dywigtpYa+1SjMc0iAc+drSDs1XzMD00C0GdeHRpINjqCX2rjMLkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsCnL8yH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13739606A32D
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 16:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsCnL8yH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53CCF1F00897;
	Mon, 30 Nov 2026 16:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796056767;
	bh=fQPFo2fLeujrQCE1qqns6Ve3riRSHM9AvTwdSNVNsSI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jsCnL8yHqQW9yLNFbONtbVVoJO+k7A0wNXsBguIGCwfIeOlK9AVjW6sLUL1g8OhOx
	 sdbrNF6byqa6j8TKZMZO/VDmTgM/8Mj/CL5V2rd+gClevv22g83pvf8Bh7OCDLiVAk
	 U+laBOWRw5JQTm0PiFAL7Acd2DxnFTmzV5WEZk6H8ZTxZ5rNYRYQ4Jr00EFZ/4LM6W
	 sOFt9eCPvSc8i4in6ocBxlBvp4OM6YX9VVQd2mDn0s3yeFmG927r9Wrw5hOOR+WWSG
	 YKNV28VsPSqBUhELcERcaN2SCdDxGXVOAryEXOH6I+iSv9LoC8Q1wi6pCKwHzMldf3
	 jIYiZ5HApFoeQ==
Message-ID: <sashiko-outbox-241599@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] perf: arm_spe: Add support for a 'software'
 discard mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261130-james-spe-software-discard-v2-0-0d30ead79c6d@linaro.org>
References: <20261130-james-spe-software-discard-v2-0-0d30ead79c6d@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 16:39:26 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-james-spe-=
software-discard-v2-0-0d30ead79c6d@linaro.org
