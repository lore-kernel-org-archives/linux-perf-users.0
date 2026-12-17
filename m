Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503879;
	b=qnl6EPtsuxXTegYW7rLaRChpeadwsHuWnsrr56SXDmYOIK/l8BcAXY5P8yBmGiaKvicm
	 ILGxklUuWolRM+U1I4py3zidvGeD3aTthoJo8Vsi3+O0Avwb1+ANjuvu2PS6qT0Kb0N7c
	 2jPe+WoTxZg7wUuRjCqbRZY4A4WCiFu0BEU6ul+FvH5SAMy6R9Z0Ks7M2DRLGB5qL+20m
	 EWyLUOmjnoqB2c2vsTQ0142xEbe8KFbg33yQY0X8OvDtlI5YN+kY3j4zjzTIo4Sg/tE9u
	 ZtXAOCX3Agzja19wq4Z7iUg1k3VF6v9ElaGEQNM6u7JSXlVYXli3mmC36/ima7EBOaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503879;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=29Wta/yE0uJsY/oFvuiohNrKhx7tOPSJkEMAOq/l404=;
	b=YYY8j4AFNCPA5qJmF5v7ydZpUBVyVwdXKQcBHNJkxy53ZEHSP4Zkp7qYWNzR1IJ+F+Ul
	 Pi+u0qnMFpZdJwQcB8lHpXyg8Lg7drRoRMqw/ZxVvBC7zj9LHbyWC+ICRIwo5f6681dWr
	 cFi5EY1z6PnHIpAnEaLoH7aZsjPd2wJ/wG77ti/wsF2JLce115wSlqLyRGUMNYoCXXWq2
	 1JQD5rsRdRjglSPBL9W1m7roBAM1ow86qzpn8L5chawm8J7cdiXWb5rynkrwy2QU90i7H
	 ULahNJKNDbsl6m1x2cpkBw52vcCQXt7f04cUargApWrV5xV4Qz+KG40xPX23u1KL/bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/bqtC5H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A56C606A32D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 10:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/bqtC5H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 390CB1F01564;
	Thu, 17 Dec 2026 10:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503879;
	bh=29Wta/yE0uJsY/oFvuiohNrKhx7tOPSJkEMAOq/l404=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Y/bqtC5HmGj18ysNtmq1JD4qFx76EPW+jPIexLegST28GsgYsc3OCOz5b6tPNjdOr
	 mSQuJMdoBsA6lwlKIbNXdQ9+e5P8iKC7vHD7AXL0Hqtmf9ZXtwTc1w5W4L/46GYNj0
	 i4eVzfXceuFlAhcpj2fUkFLOX3tpvB+XUHujP/Cl7iSeiJKH9BWcwU2BPWrIaCNE5E
	 klXW1cUpku2uy01q5X6h1RhUuHj6rksR/jtELDpSVAHSbzHEA8TqmS+XjL0ZjZcmeI
	 33rzq/dGyDaDAKmPwvMjrUoqHyqR9fnmdUqbZOyaQz4a7NaIIfwfpxdfm4J7Gyu2iX
	 TJqIT2ihxmbaw==
Message-ID: <sashiko-outbox-275062@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v29 0/3] perf stat: Refuse a group mixing tool and
 kernel events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261217100702.3502292-1-takano32@gmail.com>
References: <20261216195829.2632064-1-takano32@gmail.com>
 <20261217100702.3502292-1-takano32@gmail.com>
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
Date: Thu, 17 Dec 2026 10:37:58 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("perf evsel: Handle a group leader without a descriptor"): 1
  potential issue (1 Low)
- Patch 2 ("perf record: Avoid looping on a weak group that was..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217100702.3502=
292-1-takano32@gmail.com
