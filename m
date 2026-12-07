Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634010;
	b=LJhRS/oKDUK6zirq+f2dBGj0f6Bx6H5o8BCNrWEgyjBV/BMw+upaS+Lc9Xmvp9JRG5cM
	 Vqigii07EPjwXbYwQ8YSrPy+bqu2v1dcV1jjqwpntl1Z3WgQbW+sH8gneoyN3pBXp2FS4
	 0nvoB6LRsYQWvzRptANt0UtXQ2jg6a9oOgN+q46643wibyLmoQOSxFxWPvwgcxc4IbFWL
	 VYZEWayechssFsYzmDskmZChfYVC5JV1XuhT+qy5CjD6k/C7WkZSXkwg+LHvbuAiKhjXW
	 qyCOvdpZChzfUaABR5YGHPH3jlZARsoXkoPNE/ZZL87O8KIv/SkcBe2sNiJo/HAv1fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634010;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9PX2Nc7H4ZWpQHid1TcRo8r/P4ZckrWTDKd8Obq2N/c=;
	b=JLyZv9ildpKizgDWT6UKjRv0q/MGHCa8WRrBVBlFi5DRgX2gpUt+X0cgk9PyrhmVfqCw
	 BFWz89VLSh0lXRVMGjjlQXdSWjLXcGkV855IiPDiQ+qHEEgEVH8JtFabrgdc+1DEZ40Ay
	 KALHsQJ26rXS5/MQk0uLVKAeSRqETpiFsQd+hBrLx1N38rZ3nqZKFI823rObXZlNDtjnF
	 KmkwUf7vokovS8InW5udAK8J4YpcTasn/dR56uDn2UzjRmrtGJhYRG1nGilMBXJgS99OA
	 Pw1X6jY8Q3QXwSAv7Z+mgSSizWT/5lKAXbYCHR6KDGOLRjBerKZJ2bxflTggBz1QviA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuSby05m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F94606A321
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 09:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuSby05m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439431F0093B;
	Mon,  7 Dec 2026 09:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796634010;
	bh=9PX2Nc7H4ZWpQHid1TcRo8r/P4ZckrWTDKd8Obq2N/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FuSby05mN3vFBxBxo0m1/xGJVemWir0wWIKcd2Fm9v/Ai9EwMyr2+nPXmBb2B5N55
	 G0QRLPswXM87g9Bw6GgcXiOdHAned4SeOBz3cQOzSZOPJBGb7wpzoo521qclQ8L1nr
	 nK1iG7utdaZWYb5EVJ2JnHVVlym8pLLPbRa0NpFuJAbNfnCrP7433GrEhT3kle9516
	 aAc7kzYYQf13k4nIxVzVHJPYJftF23Pz/cqPmG66KXE+wOg2rx9YIqsC51/jpZ95ge
	 N6d7IW8Ok7c39seWZ3EbMkNy06wb4ZoqOzpTVyhYvOiH60kPZwsX686x0fgXTYyMP9
	 rgHee8GXQZcGw==
Message-ID: <sashiko-outbox-253644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] hwmon: Add support for MPS mpq8746
Reply-To: sashiko-reviews@lists.linux.dev
To: wenswang@yeah.net
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261207084012.1430605-1-wenswang@yeah.net>
References: <20261207084012.1430605-1-wenswang@yeah.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:00:09 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("hwmon: add MPQ8746 driver"): 3 potential issues (2 Medium, 1
  Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207084012.1430=
605-1-wenswang@yeah.net
