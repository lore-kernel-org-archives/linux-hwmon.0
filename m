Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240974;
	b=IXicOptMIhPad37Xd5ZMNTLuw6shBX+tOniSp4/xqACO49wYfW2yOREXXHW4+0AC0z+m
	 dRnFbWcF5ROUBbRCH8NDM8jTLQMTZGQnBn3BWhmuWIfILrRIxVpNfDvVTGHxf56o/oyh8
	 xEzgdL3utQHFTv9DXyF1RPlKcNwqdfZs+/X0b1d/kJv7JFD84o3aBATlM1nhHgUaBj4Ml
	 1RrwB0IeeI/QfCegi5kOjhFkSjXjwS6o04JLqnr64hxrXrC/W6nw2In5fj+XenIjCCJ0h
	 iv+EVhCtDAJQx0wiFqnURnoAzCOub4N61GaxqMgfoLrN1gQHtholdvrVNOEoSK8jhvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240974;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=9NSPBgvxPOPtLATVzq1+trZbLMwLu81pXhDXdLKFi2Y=;
	b=3CUEb2GVBe5D5geHHiXJ6RnLHEmsE1pH9f7WRmu0wuSHlsooKGwPj3LAU6dPOnUFZS1C
	 FpdM2K6W/i21qLPFXM4uRLBn/pno913kT6QU9jLyu80SIEZJvfq7Tg73fPczQC726kDFz
	 6LJO9LgDpoD6oPnhqGIOJcwajmiHCSOBx/a60Wm8jw2J1Ly1G3bSZGYZ8MhFTbjKWqo6Y
	 B7RrbIIcDQcHn7UJ45BYYCx0TWsLQoHjqh86b2g0Du1cqxrRZ+kCeXXOfW3KJImAJqiMP
	 +n8rt+SRLktHmMCBAKAEphlMtF3aOlLLYqmdxpHGczBaua8TE+yLdPbpaZgb4NLTPCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=eHSTbMda;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA622606A32C;
	Wed,  2 Dec 2026 19:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA622606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=eHSTbMda
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net EC701410E0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796240973; bh=9NSPBgvxPOPtLATVzq1+trZbLMwLu81pXhDXdLKFi2Y=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=eHSTbMdaooQJew0R7IR8TjTG4MKsEMtoOzr+jppmiEy1KZta8QPM02Zg5q7i26Jsh
	 0scNig9uPIrAnbe98ZqxSyh8yoVH7QnWlwwuNj8KpL5j4vMytM19QEwhnWA/cyR+OQ
	 p1RcyjVj7rrmSqmeIW8wRs8TaZ6kV19dSHWW3oUu3NXoKQPYs9xRu4HQsVWU5iek9y
	 M8lW5eR6h+rcRfQ+QsKFcfTAfHaIS14fosE+zguz3qJZPQoQI91PGUzy6EWmWJD2W/
	 QaKs4E6qbJGST6DFYdHikWez+X0DE8sTjEeJfRqMMEXoWZqjIucyijavr7Ix9NcbfY
	 ty+ZZeVTNx5cA==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id EC701410E0;
	Wed,  2 Dec 2026 19:49:32 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Vaskar Kafle <vaskkaphle@gmail.com>, linux-doc@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Guenter
 Roeck <linux@roeck-us.net>, fuse-devel@lists.linux.dev,
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] docs: fix spelling mistakes
In-Reply-To: <179592910887.2222.8084251064997207106@gmail.com>
References: <179592910887.2222.8084251064997207106@gmail.com>
Date: Wed, 02 Dec 2026 12:49:32 -0700
Message-ID: <878q27bgz7.fsf@trenco.lwn.net>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Vaskar Kafle <vaskkaphle@gmail.com> writes:

> Fix three spelling mistakes found while reading the documentation:
> two in Documentation/filesystems/fuse/fuse-caches.rst and one in
> Documentation/hwmon/dell-smm-hwmon.rst.
>
> Signed-off-by: Vaskar Kafle <vaskkaphle@gmail.com>
> ---
>  Documentation/filesystems/fuse/fuse-caches.rst | 4 ++--
>  Documentation/hwmon/dell-smm-hwmon.rst         | 2 +-
>  2 files changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/Documentation/filesystems/fuse/fuse-caches.rst b/Documentation/filesystems/fuse/fuse-caches.rst
> index 0778dd3d..de1a452f 100644
> --- a/Documentation/filesystems/fuse/fuse-caches.rst
> +++ b/Documentation/filesystems/fuse/fuse-caches.rst
> @@ -156,8 +156,8 @@ in several occasions:
>  
>  - When a new file system object is created (e.g. ``FUSE_CREATE``,
>    ``FUSE_MKDIR``, etc).
> -- When a lookup is sucessfully performed.
> -- When a dentry is sucessfully revalidated (``->d_revalidate()``).
> +- When a lookup is successfully performed.
> +- When a dentry is successfully revalidated (``->d_revalidate()``).

This was fixed in docs-next a month ago.

Thanks,

jon
