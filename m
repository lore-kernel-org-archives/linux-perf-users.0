Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128085;
	b=02f13WXMJZA7hEX4hIIzwZjIw9ED9M17adbGdmkJVa35qbc/DfbpiUh8YW6knY8xE4FX
	 RIb+ekvGNOCXaweocKOTau92dIzZrmZPS+IpnJkQuPy9U0sFkb9h6NLQsmPGsIZajTNrp
	 EyTQU6q1N38V49M00jL88svmb+qdCSo7ZtTUr9mdm4t6u89JG/5EmIUxmRtCWBVQuLpMM
	 zu4ke7VWfTLWf4RAoU39VrwHA0bPMjUG2KsLltDRAhxnMaTGDK8XE14g0aHsegFK7boqh
	 LEyS219tM93YfonkPplGr6MSXwqCJej3G1No5YXBuuDI1s2cquhDLEGrPFVoDpDE/7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128085;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6dkR3vkIBlLsKXvzqX3L9zO23OIDXZZLXknJybjx+TA=;
	b=jOsPC9loktCjzI5cMxROsEuKRqwPefzeMUsFpXT8wV6jbJfFX9Zt7VtKAEui19tuq+Dm
	 QYASpVr6yQ+YwR/qussOyq6/E7Z8h65hDIEX680PIlLCTC58Fhl14UquQ+188BcDUm3cs
	 UcsBtTNkYxjJQ3yMWgTPqBvT3iKyA+7u+uRTP0hTk6T3055vPJSjxpQmS03qJJJlv1LN1
	 8SzmqEArnkdjnn8fy1qiJNKy9vgBXAl/vOO+6YO4MNNAZy7jEgPWzEDuKdOsCjZz4tTv3
	 TznHOQeum0IKcurvckt21FrV/Uwyx2Zy5VWCFjbqOi5TKwUyyFsWRR3jkcIy48dVuWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mj+aYI5g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B573606A337
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 12:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mj+aYI5g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BD2E1F00926;
	Tue,  1 Dec 2026 12:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128085;
	bh=6dkR3vkIBlLsKXvzqX3L9zO23OIDXZZLXknJybjx+TA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mj+aYI5gHO6VUVHPOB3WNf+4Xgdy5IbZrjj+2IIh6OkSkHzOSX0bnZVmAP8B5G91h
	 LyN2wl8HiTf+gNvPevKeZ6Id7oJ66+dwpbvwexKisP15ONAWAbIYBr5RIHGQ3WogST
	 eOQtaeDv0iJF9QA67rpTev+zu8O1faFXeI1/7pgeOIJcK40UIX6NeU59kiJD0EAlaQ
	 dmCVfhV2zO6xgcc5H6FJNdrRPTtk5lbwT8QihAkPigX/yh1hn9DGg/LIo2K562SoN2
	 wZARo0S3flxN3D1upDWCOUR7rPwwMPW94u5iSg5EFIeuRyI1rXZkk926VNXbkb07Lq
	 nbwa7YOT2RUCA==
Message-ID: <sashiko-outbox-243260@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] perf bench mem: Add support for PROT_MTE
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGllcnJlLUNsw6ltZW50IFRvc2k=?= <ptosi@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261201-perf-prot-mte-v1-0-4dc4e1da7460@google.com>
References: <20261201-perf-prot-mte-v1-0-4dc4e1da7460@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 12:28:04 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 2, and 4: no issues found.
- Patch 3 ("perf bench mem: Add --prot option"): 1 potential issue (1
  Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-perf-prot-=
mte-v1-0-4dc4e1da7460@google.com
