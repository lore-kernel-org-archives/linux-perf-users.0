Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934523;
	b=Sbgqi/narSMpeOFXbroWfodXJE6r9F1Rle/O65IVY7r2G0psi+LjwnA1tqnvm4AQXeSH
	 96lru/1TXnp7bubbm/4M1LQU/0svai92Qy/brp8E/98z+LRvrFmc+Wiq2ccDnRGdf/cp/
	 oYROQ7D1sKtcGPweBqrEstpT0006w6+OHDAYv9Vu1HWEKndJfNMYm2kJRw9D1i1PHYHTF
	 0+IsulUi6EtAEilrEObdS6SS6p6r+o65Y5751zhPBRoAK8HlqcP84g+36xY9XvDK4JPlr
	 QRLntfbF29cTWNAINsKaw6DlwgFcTL6viPN95L/Ftiq4zkESg9cDE5qVC+gND4WNjRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Tgiwf4Cpo2mqZzr75UARTfbgJaNNyrKj3vj2fLqiJ5A=;
	b=sSHtnVUKu2yb1K7jH1Z2WZJoO3WyeTfh7XPmJNdnjA2WAFUKz9bCMfsW7QB8vceMA+iJ
	 M8d24CLioPZv+G4mJfI+0igvdcnCJ8U15eJR0pBL+WJKORHuQaKHGsVGMbfZZONOaGUvA
	 G9F5nws6ULKCJk7OwCLF41tHUGHR1ZzfPCXObDlLtO0CVYPsHaF9K8chvuJcppuuPl3J7
	 luUf9+k7i+BJTcRg/AisM2Xj91vRWHkwaU8eH1nqe+k+GCH/ig1ZmfK46+1u3QD4DOvZu
	 QbzhuNaVtyDu/oc1F7PQy9hXrWHLChNMTHj86Qdd7k2179e9VBDIAMp/FPx5li6VCvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=iYIh2wG+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5188E606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 20:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5188E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=iYIh2wG+
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b502b9b702so1971987b3.3
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 12:28:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796934522; cv=none;
        d=google.com; s=arc-20260327;
        b=nIGPDr4gCXs1KIw9zvZPdABz+A+Q/Ti9IW0p3FoEVoexohoGn0FMc11rpHNdYBrfdF
         /F2herLu8PmnmFC1HWL4QiivxbEwsb7yvlWwODgb/yYfeX9rZ5e2dBK/VpZ58FIVrtXh
         EjmxoJxKqVXyV4iljplJp7dvEuy2xDCj9WYsaYmmfm5CSmbvo6hYufxyehChKmWZfZKz
         h5oWXK7GA1MXiiUt4BgUVODibNS+3+QEOuEsvAJX8wEq7xb+4hTsyw5NK51ROHQSN1Kq
         yxPqyNIp8cFWsPWXrl5YkG2v5WgUGnUUhEVKI8UUi4WSE0YtD78tlRBP5OswKYQXN3pq
         rURw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Tgiwf4Cpo2mqZzr75UARTfbgJaNNyrKj3vj2fLqiJ5A=;
        fh=TDMmVqTlQpMCKTUybJFZ5hXyZfd+eUAdarbYcoZMCXg=;
        b=MsZi3YgOHrCCVI/PpeVE+4FW/LTAbHI4MQHpk04/xtc02iIgFyBxV8gMO6KPn9ZKO/
         /jLcOR2MIniTEQAwT2IPgRZKIWBs2EzD3tkMquHv3Kp/WMX+98dx07Voxwa2vf9lBEWU
         9ijHQnR8rlqxDYtTdHJqUwsOzqjKAPW4oBGsM/7hfRi3yqspCT3gsDI/qozhh19CnV8E
         Ho2Gy7JO+UcKD5V1Arc4qbUdMopk9Qm2JWpcUC2QVG1ah9RtSWAElrWh34+sHcN2kZ0z
         +vBcokic+p5PBPMF/f+jdSzsFlf7ANUaYFXBdvbmiVjHozyk0JFu+WJlANGYnt+y5ihZ
         JTDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796934522; x=1797539322; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tgiwf4Cpo2mqZzr75UARTfbgJaNNyrKj3vj2fLqiJ5A=;
        b=iYIh2wG+zaKNwInFIBqpyHI2KHgX2fJ/THgKQRbETI1vcCc0yWKxq5/xFf3lBVvJru
         /VWjt4QV1SmAF5uGS47JqXbmuctY2a5ZHYqpuG9YEBy3JxnCB1yHZUSLNfK8f4QDBfRe
         N5ZXvioMDL8j0n6160a1UcNedBRL05nHZHRn4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934522; x=1797539322;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tgiwf4Cpo2mqZzr75UARTfbgJaNNyrKj3vj2fLqiJ5A=;
        b=O/g4gEOA28dmkgr1iZO1reNlwJpB8oPDormCVsh5x0EKWJ/4FRlX8sV8295dUEwRyV
         61OiextnQ1dykQvY+OBtQf2VY89lKBaZQHQ0/DHZcONZa6HGwGwjKq6ov8OPJVm3thAz
         wjshYh78rmtul+w8byzK0A92oEDwNGaYdLxokvK2EwGOBO411232QTZy9p5Zzvdh6vpw
         w+BlDAGQvDYUPjhZjKEhv4NuyEqeBaIU6Qdrr0DaEu2/q+MYIMlXcDhE9QfFkhFFR+n9
         GVi1xLhbv7xDBCvuezb+2PD33csoHn+L2ibO1q8H07z6YmXCujGoCTcPRyvuq1KdqSJw
         wFPw==
X-Forwarded-Encrypted: i=1; AL+hErE/l5k31biV5iuch26oBZdxZHsjeMYsL6tOOe8Ox6HpoAvHIXOTgoIiNWFm8hx3tD4dyOkWV/fCmSEEiyGsrE7s@vger.kernel.org
X-Gm-Message-State: APuU4Z+d/cQ/IHSo8tQpvGeIVVtFOOq6sGQfOGRnhRgaE8ea15CoXJKI
	k6OykOXNKVdSXprLu8BJ0L9+cPXgmm7ztsAqyH9KP8wR+bhIr9b8FrVCrQd2NOKdcHhao2QflM5
	QHS1QVRo2d+3mKKZZ+gdM8r88Sda79cT+KPxzdUogoQ==
X-Gm-Gg: AZFdTZejPBf9qeDg3ZxKj7DPO0qQhuOqBdXmkUHLvcIus2lqJLmt3oNycxQZVxvxFDR
	heOrJje8S/4xNjjEWqHFwSp176u9HJwuZz9QoY2cw/GV/nLbWidXxDkuIa6Blss5m0H9WAbTxKF
	ZQCu5o1aQjyw4snvqZhKpXhp01DO7dysbLYByRaXQW2I8xsNrwuG0TfTF74RcchI30qVPHHjQIK
	g1kjjlCLbNAGWDM0XAV+L39t/TWU2y6liDvTLUHUlXzxGBXP9Ce6Gwi3ldvhLqibaIE6qhGCrHm
	NW83tnGjDg5CxP+mU4G+1vJID7On+6t1vZDecO8sLt5Vscr02QoSP8GItNI+vA5GSRoEf5tvp4c
	+5DgiRH7mA4oovoKt46VU7b0NN3g9VbMNBBvvPzbrTzfbS+kv5Ks3Y4Zpwr5GZhls6xpHmw==
X-Received: by 2002:a05:690e:1914:b0:67e:d3bd:d29e with SMTP id
 956f58d0204a3-680500e9a89mr233666d50.92.1796934521604; Thu, 10 Dec 2026
 12:28:41 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210074926.84472-1-namhyung@kernel.org> <20261210074926.84472-25-namhyung@kernel.org>
In-Reply-To: <20261210074926.84472-25-namhyung@kernel.org>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Thu, 10 Dec 2026 12:28:25 -0800
X-Gm-Features: Aa3M54o69AqvcapqG_ySBmffAVw__9CCIFbDnSOLTagviDXc022VFn7TQS6KZrc
Message-ID: <CA+w=M=TXNvqGZbC9h_SkxvqJPozGci5XPnp8=HhwMBYFiJDp8g@mail.gmail.com>
Subject: Re: [PATCH v2 24/26] perf symbols: Use dso data cache in dso__load_symbol_names()
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 11:49 PM Namhyung Kim wrote:
> Because callers of dso__load_symbol_names() hold dso__lock(dso), using
> the locked DSO data helpers keeps dso__symtab_type(dso) protected
> without adding a separate mutex to struct dso, while keeping the symbol
> table file descriptor and read pages cached per binary type without
> interfering with dso__binary_type(dso).

Both callers, dso__resolve_symbol_name() and dso__named_symbols(), hold
dso__lock(dso), so reading symtab_type once there is fine, and the
_locked helpers keep the dso__lock() -> dso__data_open_lock order from
21/26. Checking dso__data_size_locked() once up front also means a
failed open costs one attempt per batch now.

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
