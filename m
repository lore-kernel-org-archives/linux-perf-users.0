Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228941;
	b=fjGppiwUIS0sA8M+0gauAADjDJXBs7etsL1wnYTVJmsImCpX9ImOodqbDGQ8hA5sMGTe
	 9++zbWVmk/MlY3i05qxQQvV63oELz2phHJr1jkEVEGSnCdS7FPf6yhaSGjbhlIVf9AA6Y
	 F0iSckmMvQXNiw8rPQrot7UJoLPwby2loLz3kUI/6F+U0x2hkBkV98s605sDWOdASvAug
	 /bFZkSeF3RfmWu5jkmpOVrKh8mYre/oo/VgWuhgQULhbVoS7BfbiHNnWTxf7AnV3tvgxE
	 QCGIiKHSEtKrwg3X4K7gdnjM2QgoVpVYOgFLc4hupXueDjl7bpccHJCj97wbU9EPnXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228941;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oq9Igu57l5SDDkpfcvkkYBrYuoT7l0M8IeK5Nc2enaU=;
	b=bNuPUQuA8vUjvJB1i6u59QeT7wxg8rXB4NX7hB6sSQDcFBBqPFMbG443zKwPWHRYWyOZ
	 kkm4wK3jpe07AZuYZzHEyivI7IP1WFBC2O06RLCPgTWR7//Ju7GmSCU3q40LPuBbCsIHk
	 AQBTIqjHduB7Z+mFNhtcUAxjTqSg3Ki6jPScH2EaFBsSM4a4tvkb1F4XESidIFUZnY1gQ
	 xiuXHTXgSuFTGoZbr07luVlcCulv69JY6Az1SvW/1ztWurhrjiObLHzI+Xb8OqmxQ3goT
	 hs/jQy7Nh9CiS0IitU2vDGz0KZtCf9CZqq/8KnPqG7xLXYQVnsurQqqVD9EacX4q/jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NL8qwkag;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F451606A684
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 06:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NL8qwkag
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85BD1F01565;
	Mon, 14 Dec 2026 06:15:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797228941;
	bh=oq9Igu57l5SDDkpfcvkkYBrYuoT7l0M8IeK5Nc2enaU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NL8qwkagO9TfJ30ghY8+rhMXaoBzj/4kAktnpMkuuUf7wRkcbi3jfN8AeAwSV5MSE
	 nfRpUVe7tL4TzXTV64i48qpQmP5dPKT4F7nHpHfcsb+8FfBqseGkQ6y0mHSTMU4kvu
	 1IlQ0/IW7o/YQN8G2W1D/oae6ciMAKh4hdt93O8GymzqmmxzncX21JSXFE0UbX5p/h
	 KU8gJDS+c38uI+liyI5+bnm10ZrgnFy+j73jZoNt/EUcbAucoe2yuqzPxYMCdskqD5
	 QfTURlybUMIg8Yw33FjDMrHtXZxYWcsC04cG2UIvSJnc1Pi1+YW8F4v91XLHhCH7vm
	 eqqBsBwUQnL3g==
Message-ID: <sashiko-outbox-267895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 0/6] perf stat bperf cgroup: Optimize context-switch
 scaling and lift 128-event limit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214055428.1575757-1-irogers@google.com>
References: <20261214055428.1575757-1-irogers@google.com>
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
Date: Mon, 14 Dec 2026 06:15:40 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1, 2, and 5: no issues found.
- Patch 3 ("perf stat bperf cgroup: Cache leaf-to-ancestor cgrou..."): 1
  potential issue (1 Low)
- Patch 4 ("perf stat bperf cgroup: Decouple cgroup enabled runt..."): 6
  potential issues (5 Medium, 1 Low)
- Patch 6 ("perf test: Expand stat_bpf_counters_cgrp.sh for mult..."): 2
  potential issues (2 Low)

Detailed reviews have been sent as separate replies to patches 3, 4, and
6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214055428.1575=
757-1-irogers@google.com
