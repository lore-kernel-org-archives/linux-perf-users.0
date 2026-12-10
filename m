Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889758;
	b=LcIgW6pn/8MMJ2/eslShbNuANh3XP5QMms67SSAMRcaDV6kRLUA4O1g4vJQgUls2R5dB
	 NFpF9G67VagrUgLY1LAUjZRWuyQ1j9IPbp3+TTUkZ8I/Q+IKsfFiCnzrlSeVX4ZIjq8N0
	 eawl9/qVaz5N5AmZPprAdu5SpZkCe7AcN8MMvEs1sFLpoNZ81/C21JUPuH786dqd+A1UY
	 5Ripwcl/Di0t1z4QLuWjVc/hOfNazLgaLbOW/+Ud4Pw6fD7bSi/L4u8YdZHeTAEA1A6Df
	 zrp9yRfsgrIYNpQNO5qEJRt08Wj6ZUVMMUDeax6u+rQ1MEh1N4eqnnRWwvEn2boyUlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889758;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OV1kBm65OBFZH7a85lT0GjhLghPynsaIMuIw/svYbmM=;
	b=UHfwSMBXOek3boDN14b2v9C8yp5LnFERBUSIpAvA3zxPyAh2Yi/unGEG8gjFm1R1xojo
	 lwJYqEMvqkWu9pMU6gynRApFi3N2b173QkDendxZM7ndFfDToBXiURykxZoJEc69KQ62Q
	 gP3PjJ6anGtIDLZNrE22oCvP0k/hTXP6SVPo4Len99HpKJmgAmgYHMyl1iFlGSlDc18Rv
	 H1mso2lJcQKhHSBz1ZHIg+/4gGYEvcLEVXBau6gsN1K42fF0XgGBSvGEotGK7BGYk61sX
	 DPpJQX+5y8xJ37+GS8LlZ6OM8fhSvsGEB6IM+obdEVKrb6/ZGOVBwQ4WVciTdlfqyKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jallyeEx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC33606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jallyeEx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9A481F0092B;
	Thu, 10 Dec 2026 08:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889758;
	bh=OV1kBm65OBFZH7a85lT0GjhLghPynsaIMuIw/svYbmM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jallyeExCgIjg5RP+OkXei1/8ZZsQk6AidzlokEjvbq3Dg4WPU9uRf6DkfpFL5+v+
	 /lvYwy8CgC8iOLV+uQbBiyBbqDhXo7P3bxnKzSA2NQqDxf2rSyF2hWfu73R6Wsyk7S
	 rkivk5h3jqySJQIK0HUL01DWu9AxH8Emdr8Oes1RarIYZGnop5wEKdYPSYQ+h7PUy+
	 9tGuL+zlH23o6F26wiCWjhwIXAGpKTkxdlV0n/2NaWdVVFA9iHxpoDvGUWHpMGJEv4
	 /FzTFDIG8THiPNUxY3K6dEgxpLEw02mD+nHPuM+Hq5fDu5hTpoDo7pPj7UsvKf7ZRf
	 bN0p8th67lL1g==
Message-ID: <sashiko-outbox-260463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/26] perf dso: Save errno before pr_debug() in
 do_open()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210074926.84472-4-namhyung@kernel.org>
References: <20261210074926.84472-1-namhyung@kernel.org>
 <20261210074926.84472-4-namhyung@kernel.org>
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
Date: Thu, 10 Dec 2026 08:02:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf dso: missing Fixes trailer for do_open() errno bug fix
--

commit 3a0d9abed13a1adb933f06bcda74368bb6903202
Author: Namhyung Kim <namhyung@kernel.org>

> perf dso: Save errno before pr_debug() in do_open()
>
> In do_open(), pr_debug() can call stdio, time, or UI helpers that modify
> errno when verbose logging is active.  Save errno right after open()
> fails before calling pr_debug(), so the EMFILE retry check is not
> affected by debug logging.
>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>

[Severity: Low]
This looks like a bug fix for the EMFILE retry check in do_open(), which
has called pr_debug() before checking errno since do_open() was added.
Should this include:

  Fixes: a08cae03f430 ("perf tools: Allow to close dso fd in case of open f=
ailure")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210074926.8447=
2-1-namhyung@kernel.org?part=3D3
