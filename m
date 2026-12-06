Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599207;
	b=YOPhOL8kvg9ayOkhO1J12JDX4VOmQapN5Z47fAAjXKMaZaUBi286vymFH9o4UmupK+R6
	 NK/p/RMW9BUxpFeTK97z/+2z3RpTKqdvPfoG3xSht3nr3Kp+MrOAAqnNruB2V1AFNtysC
	 xLrFGT9/xEBH0qAlXrAdA+Mg0x6wUO7t5k1QAHfobKcNBGdJFvWvm0/5YIfkH4yDLj5sv
	 aymiivIBJBDMvR7hnqxTAxHG1to4SoebwLUaUOjknKNmTN2l3ZmGrmd98a5lhNkxCsrG4
	 M9jYej/tp+oq/XDs9mYJCv7rwMTB6GRsFjs37yL2TEe0FUzNOmsmD4VYqkN/cLI5XBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599207;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xt1XH7w1qVXNPatMcn2igLSDy/aFWp7BAwG8g4soa8g=;
	b=lURGShmM9b7LxwucY9h4xNMKNEqHHvBHQCr66bC5QXaqj3hERpRYmbeFbtTbI96I1MbF
	 47TMmo0RFtNWyyYgh3jrSLPj0z5XgiH1VUw5dL31vjuBVhJNB3R4vnmDl302gZLRfjbaz
	 9clyxHJVwF7aoUr169DZBm+GyuyyeoIGnVn2hF64jTXuMNtO97ynCzmFunCeq43QMJbSh
	 OAyZ+24HOP9gKQzR6hPFGei7QODcwAXClMgOE1hcQXZT0NRAE0pXyzRr+1Pw/2kad7f7R
	 kxyE8eMV3XHcsOQtncelOBm9AGmVLRm0rQaDptfBLdbJ4VYZ1vZ4nAPiP66YbwBzQEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3QSJ5Oz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523CE606A321
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 23:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3QSJ5Oz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0424E1F0093B;
	Sun,  6 Dec 2026 23:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599207;
	bh=xt1XH7w1qVXNPatMcn2igLSDy/aFWp7BAwG8g4soa8g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G3QSJ5OzGU0yLGYIav10XPxXJ03+hzuHOBOzkIyLXLxcF7bqezHKk+nFF2dkrPxry
	 2JQSUJXnGDPiTUNjAokx8a/hfupZOFTeLpEwkPz8WYv+WdqhZ7YBKY5HiihNtHt9ZO
	 0aGjtl30NWE0/er02h2bdVL3e3RlpPvsJaKwMFxfTX2UfrLh6YkzzhgZqxEF0oiHST
	 YKumU1gOUkIWqoIk5ztM0DrqotRJBkhfUnSFMAafSJLgLdrZoPUvOvATVykWNaDQEq
	 9kTJBOJGxepoq4RcIxKQtmEJIz7gqfARoRVquR/PLaoIKVelqrQmiRO6yIIsY7xws/
	 9X/N+NsQ9sWiQ==
Message-ID: <sashiko-outbox-253020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 00/21] perf dso: Per-binary-type DSO data cache for
 lazy symbols
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206224731.3306351-1-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:20:06 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 21-patch series:

- Patches 3, 4, 10, 12, 13, 18, and 19: no issues found.
- Patch 1 ("perf dso: Find binary type before checking status"): 3
  potential issues (2 Medium, 1 Low)
- Patch 2 ("perf dso: Add dso__data_status() helper"): 2 potential
  issues (2 Medium)
- Patch 5 ("perf dso: Add dso__data_set_file_size() helper"): 1
  potential issue (1 Low)
- Patch 6 ("perf dso: Add dso__data_is_open() helper"): 1 potential
  issue (1 Low)
- Patch 7 ("perf dso: Pass binary type to internal dso data helpers"): 1
  potential issue (1 Low)
- Patch 8 ("perf dso: Maintain separate fd and cache per binary..."): 5
  potential issues (3 Medium, 2 Low)
- Patch 9 ("perf dso: Pass binary type to dso__data_get_fd()"): 1
  potential issue (1 Medium)
- Patch 11 ("perf dso: Pass binary type to dso__data_read_offset()"): 1
  potential issue (1 Medium)
- Patch 14 ("perf test: Add tests for multiple binary types in DS..."):
  6 potential issues (1 Medium, 5 Low)
- Patch 15 ("perf dso: Reuse resolved binary_type in unwind and i..."):
  3 potential issues (2 Medium, 1 Low)
- Patch 16 ("perf dso: Allow standalone DSOs in dso__list_add()"): 1
  potential issue (1 Medium)
- Patch 17 ("perf dso: Do not mark permanent error on EMFILE"): 3
  potential issues (2 Medium, 1 Low)
- Patch 20 ("perf symbols: Use dso data cache in dso__load_symbol..."):
  3 potential issues (2 Medium, 1 Low)
- Patch 21 ("perf test: Add lazy symbol DSO data cache test"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 2,
5-9, 11, 14-17, 20, and 21.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206224731.3306=
351-1-namhyung@kernel.org
