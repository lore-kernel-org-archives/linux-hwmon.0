Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652571;
	b=eizJRuGluAsgLN8pObukyWdsqYwRjC5ftAvHuSspUkZS4mVBf305AV0bH9Yd7Nw15a19
	 A0iHTjom96PjVp5QzxKLG3+Z2+2jO2FMkBgvXTqFMizJJtGhYLjVmfsc7uZxncqHh3RCE
	 63+RKzRrRRmDyp8HjIUo77LDVj3wR2IzD/9RZlzGYxhNmEWRJd9Lnj9kx6XCIJ20cFTI2
	 nT7HkxoNkRgkmUSAHe5U3uupdY7cqg7f2nyS436DGZLbuN+XPz9haYxkT4mCPwPdq/cT6
	 Vo7kry0Fjgq2DcUBXQn5IM2spNv13c2msFF2mG7doTMhX6vRTev9lhEF0feV30DADtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=a9PyW3sd9Vb8Y+uCM6XV0EIP9M7EOqTtN2hIF5lTexw=;
	b=Yznkc9zCedvmtw5fPZDO+ATVutjTNtj9NkI3uFrpwch3TtrSgINpQxd4XRIzXuT5pBNB
	 y9A1KSwnlFUJqKkq2wLBPTcG4YweY6o1Xt9evh8zsnssd6iw/sHNPMd7NtRffFbJknUC4
	 FtrRPVrC4jtsiX1CowXH/U1K1fN2aDbLGf+eUIA/wyITO99ZERKp89jT5bQ1+ATX//SXa
	 2lker/clOQG+d84mBNMX9Lw922BGkqT2aGaOK66ZhkaSUvybDbwJl7c53OjAx1hZMnRVx
	 H1iunPkb5/v+vhRDtx5eXipKZ1PRsHT6qslkJ7YWtHdVSFUeycPuidkfoD2+sCLVvSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2IpzM0o;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0727606A321
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 14:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0727606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2IpzM0o
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so26177585e9.0
        for <linux-hwmon@vger.kernel.org>; Mon, 07 Dec 2026 06:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652569; x=1797257369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a9PyW3sd9Vb8Y+uCM6XV0EIP9M7EOqTtN2hIF5lTexw=;
        b=c2IpzM0o3uibNMPLoSbCgG8A1ovKDlQNXbNyxdkdLB+t5yupfpppAnyen8hqcUHq19
         2aTXerLml2gaXV96XtK0KFEDN79LcRlvISNf+RCx4Ioa5uDvsaq07il9Xi8FhKwXD6vr
         BI9/gvUGykjI/sz9zwoY++sFW9ujux2CPe5JvCD5k/uBpApvA8jzUTMAP5BK1ossI5NU
         dItnd+OVCW80r/he/XqUcULbV3vTIO5+irqWC0Wkmr9+aNnAdalto68Fduxb47cBB1S2
         oH5hbIYTGK2cbfaWuE11Tsh0yVc7tF03F30eLS/944ui5ltAZhZyAzJqqySoGTpqPtMR
         hFow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652569; x=1797257369;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a9PyW3sd9Vb8Y+uCM6XV0EIP9M7EOqTtN2hIF5lTexw=;
        b=XM8cqGkRATYBdkA3BeXwOz8mM8jYMfNJ0nBd+u2T/Y/gxdxNr4tBRS8eWZTFYpU3+B
         PGUxyssh6q/rkgH7cpLNJb0Yqo6ttiSZjue+SdNsIb5LSeNpcScpE6EEPifIo5oB0i/u
         YF4cehumt0wex4MqF1Rb2DmP+QuFEERSapnNn8NhgKDH1NmJyjyA1i8pkX2X56kC+ksV
         KbXB1gp9h13ochcDGJD131+K7dHv5lt2QJCfggrP5927wB5M09JXHV0PIZA9wIHPCpU3
         YVSU1kZUgsPtVJxn/UMqkDSW6H7EBC/gshfJAFGYtH89+wel2BMI97wOyBlg+5km5cQg
         Yu7A==
X-Forwarded-Encrypted: i=1; AL+hErFY3/NpslvGQdWTwkke2nnnIiuJ9iXKFUM7PK58PhtZZgJ023jdxadeGde3zu90n2ssnUpJDrkdYI3+FA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+IDNGatuLAJQlzXEYjsW2DapsIyBLk/8gvSNMDVtk5v6rGLl+d
	pGksZoUhVBE5R1gHcifN77/fEWwDP+YfTuLV8x6ZZOXnJQD2yD4Fbfpv
X-Gm-Gg: AZFdTZdW2sr/y2CN5OtwLQvS0/Z1Xg0+cREsx5QuSHDnKSFwnR3hZtARAB+SxNKPla+
	kjdJpB1FeokX241YjahJyYhXOYaAJNlEmh++MKy08rrYwO92nTA1/5X6ManP6ifx+21WbsDFDEP
	Y3JoOadJcyYLgKKVqtGeSKd8QRdJ9XIntxnV1FSAAI5YPz7Mj07pDAD/rQVtqhU3L/zRtlnfv8m
	YubQ5lyyhio+/3ymiPwaJ1kG1g55rZO4lYvBXYBZoWDprMmKm2no7QHzZfV7il7WFEHv/PPKcif
	3qsq7gTgHABwWzRusn0QDzCbTegRYbrYaHpsMhJO6XmdgK94riD9bzbDmeY/6G7vO6Tm4O42wdh
	HwRDyDE9gZnxHf7DqyyIYiOd45gBnOpVF+A+2Ug3CXHs5qKtx847UGqSnMb5mvb8SyUUB0NoJEx
	Zzhe1Iw99+r0UvhapiA8EA7aZ3GrbfM3Zt2Qqahtdz3xAFiIlTZVsHAT33/Mvb7LiNliifn+xR5
	30uppYaH2jTLzZsyrMfeiilHGNAI9yt3EpjRCjb1L5eQDRvz0OQfpjZ37FtIwPAZ5IrpmE11vLq
	uD9S/SDO2zBvY7cs4Z2WehVEvQ7W4+GZSB8CjILL9x94VUi/iZZMWw==
X-Received: by 2002:a05:600c:45c3:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bbeb876ff4mr200306485e9.7.1796652568832;
        Mon, 07 Dec 2026 06:09:28 -0800 (PST)
Received: from CachyOS ([176.88.127.1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm17068501f8f.6.2026.12.07.06.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:09:28 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: jm5905938@gmail.com
Cc: linux@roeck-us.net,
	linux-hwmon@vger.kernel.org,
	bakshansky.lists@gmail.com,
	sashiko-reviews@lists.linux.dev,
	sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (coretemp) Keep core temp_data on a list
Date: Mon,  7 Dec 2026 17:08:56 +0300
Message-ID: <20261207140858.152531-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-coretemp-core-list-v1-1-f8a8a5cf1dea@gmail.com>
References: <20261207-coretemp-core-list-v1-1-f8a8a5cf1dea@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 05:10:48PM +1100, Aveline Noir wrote:
> Only tested in QEMU, with 2+4 cores, with and without SMT.

Tested on an Intel Core i7-14700F (8P+12E, SMT on the P-cores, one
package), kernel 7.3.7-2-cachyos, with coretemp built out of tree.
Base used: 19ed1ea2376a plus "hwmon: (coretemp) Remove unused
for_each_sibling() and name_attr", then this patch on top.

With a background loop reading all temp*_{input,label,crit,
crit_alarm,max} attributes:
- 30 rounds of offlining/onlining one thread of a P-core, then both
  threads of that core (Core 4), then an E-core (Core 32). In the
  first round I checked that "Core 4" stays while one thread is
  online, goes away when both are offline and comes back after
  onlining, and that "Core 32" goes away and comes back.
- 20 rounds of rmmod/insmod.

No warnings in dmesg. The only new taint was the expected unsigned
module flag from the first insmod. A module built from 19ed1ea2376a
alone also passed the same run. Not tested: multi-package systems,
suspend/resume and the error paths.

I also went through the diff. Core entries are only added, looked
up and removed from the cpuhp online/offline callbacks, which are
serialized. If rdmsr or create_core_attrs() fails after the entry
was added, create_core_data() takes it off the list again through
destroy_temp_data(). When the last online thread of a core goes
offline, coretemp_remove_core() does the same, so the list is empty
by the time coretemp_device_remove() frees pdata. The sysfs names
still come from cpu_core_id, so they don't change.

I used an AI assistant to build the module, write the test script
and walk me through the code. The test runs are mine, and I checked
the paths above in the diff myself.

Reviewed-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
Tested-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
