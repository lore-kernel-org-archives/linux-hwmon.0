Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797230954;
	b=C34/JqzGU9oU/VIJvryO1Ggs+yvNAt+YZLVt1ZyW6Ut/H+hRT5CSN+solrC9licj0OKO
	 wedEz/l0YUjpoUaCOB6U9/46Caezxrl22tyG7Qpt6t9JH8+lJT//euy7q/7as3MQBMkCW
	 XqbJNYKmNavY/Eo0fUORQ7OZbXoa/XR3A7D7ZFJjr3FRJV3/yZbBGR+F9MTOStQLpJr7W
	 IJZpyURTKoddn59cSPW3uoMQnvaDOeUF8Yl+jz//jLqzTVxPuQ+mJx6Yl7WrntZPAakiX
	 GmAVsolBBWVKVLUzJvm6J1RDSeLIPpywESExahJnJ4OALjtur2vZnf5mj5UDdj5wANw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sgv1ahPjS3B+P8B4EDlk/tkWgivTs1MzjRzxA4/4VR8=;
	b=0yqL/JPvcAsTTH/cWKXtM98ulruIO1L6JHE2jL344YhcZ0FDLVCD7yRqAJKNkGC7bGDJ
	 RQCpOJb4l+OaSAXC93E4K825bpLWN6cQHIyndnbLdkfjY0bhvnpYVe2oRMrirYa90gQXL
	 Z+a1WP1vEz46/nr8y40th2Q6fVPDvlfyqO+BwZ0euTvnskwHwsaq+Kz1g90u+6PPQLx+L
	 jYx9GyoTetB7IYO9rM6DXf77BQBhFSXnShjmQ91Ra0i833ALxHfvUF8WpeJCNbc07ApFB
	 ojkII9mwecFUpTjhn/1gD5nUAp9WpiqunmLVM0ZGAZ3gBEmGuLSGnlMhAqujPtseUTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qRgd0dT;
	arc=fail smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80CD606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 06:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B80CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qRgd0dT
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-560292028e5so403451cf.0
        for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 22:49:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797230953; cv=none;
        d=google.com; s=arc-20260327;
        b=gTFA6jLnyB+Fb2Tmixqw4LqXjJzHx/8sBUhTmXDg8nHtsWDb39WnnevrmpkxltRu/W
         bfxXVIE02jxoSnvyNSRwBJRJ6Qr9D0d7NxfwmG6rntyQ0VLqg5mf/+FUgiMqBJ64YWgt
         RR8UZg5mkZDP7m9JdbR/mYJJP4tlhKaCuF9b4Dwr6bz7TRAV89aUqT+eYSMiwx7xKK0l
         7PMnQioE+yMVLLpEcbguIrcip1ILDQPjVbjTjTVmUtyX13aZGeX2ExcYqfgKao81Nnlu
         k763GSWSv9fOJADkTcrVjWQgDimY7/fXc1VWvEYijDRnuTDJdMIBnd+OhwY64XSTqpn6
         uETw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sgv1ahPjS3B+P8B4EDlk/tkWgivTs1MzjRzxA4/4VR8=;
        fh=GGG3ZcWlHYUcXioIZCmQ1h2qD704460E3n5NjbN/W9o=;
        b=L13xe0PPl/lUABHrEHhxaadpsbmiov4exs+Nwd0fsEx0tceCXof0tXokPfT2FnEm+l
         0B05JWecRQRSqse/5XRrqK9OUrn5k/ik0cso2bdhQuGCeJ21jsIVDGjK3Fu90ysHhNRT
         tk3ywXc3Ji2N0ld0HhOiUkUXQCvYP4kqgP94WrQ4kboyJxoIGMT4Z0WQibbHx2CoF9r4
         Eu5Ph8KmGgUPxNr5Qjd3rXKdltYDxbLxYnEEVwAo9bSCzxNqlJqfThU7QWdSPy2eDEuM
         /7cOA3UHGe98a0ZHPPk1sxCyO54y7UcTwJEaray4xFHLxZyzTDsG2a+Gon91aB+eaPqN
         b5pA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797230953; x=1797835753; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sgv1ahPjS3B+P8B4EDlk/tkWgivTs1MzjRzxA4/4VR8=;
        b=0qRgd0dTx4XcYzjgM+ZtNXvG5dcSmB7EpKERqfGOvmo/tOQIPGo8ctR+M3a7IIEevD
         FqJltmH8ZZd8YtuVR/pM5e52ZO+14Em+gK+S1BH9PalHWQtS0zapAP84kGwicBMgOIlc
         JIOg03mdbcb4utlQlToHyeqkrX2Ba7vacnbA5JDqtgBRT6k62PRXXTWbYrQMPRh0vrWq
         qqs7KUVSrNB3Apz4Kdi8KUMJIKJFcLjJwukOuvHuwm9eiaagr3BA+QvoAWist/RVckrV
         DqAFk27heYWK1H3dz6qb5fpzbrD99/mggywvBU/apkICHm4ZLsko9q28Pb4i5AAVbeGp
         M48w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797230953; x=1797835753;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sgv1ahPjS3B+P8B4EDlk/tkWgivTs1MzjRzxA4/4VR8=;
        b=qQVqxyzf5QTTZ6736/uT4a4/eQaJpSYQFYVNFYtA6Y42fNrSx4D441I3MdFmGV1E5O
         ssprH8bJzAytDt/iilVpvZjsk5IGv87FmTiBTe9N36xI7yMpPD76ADrdtJv2dcemIRAp
         RYyS2qR39OpkFrfimOtpFb81kEBzfsmjiSndmANgL/Jmt9w1ALhPmSsAO25XhN1JVaFq
         CzLStP2+kXYQIwStJgQwbMqZfRPto8ErKmPyIoJs+yzplpoRgNJTZnGwclTP1QFV+d7L
         2Gwtedfpvf0281dhzJUucWsrcvtEVnWJsUcgx/c90ecTYAzI+LJuUjlb+ad8I/dsaHLt
         aIXg==
X-Forwarded-Encrypted: i=1; AL+hErH2DccUEKejyP9b4CXgoPbuY9yCnsdqcXMaICCXxzJl507LWnTX1h29xjCrhwSWL24dK91oUzG3aWtOBQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+GMJ2CMPWpfIjaCgKx1xC9/dEQuUnxGq4aadq6iipi/CW4jZph
	Ly8yUMIoamCair3yuPQtqCDqpKClleYY6uO5n+DGhCDmR8ip+QS4Hdk7YUun4UissUB05GBlEyO
	8R9KblXQNeGtKYUDy+EFC9xrZTqugNd0=
X-Gm-Gg: AZFdTZdNkcXYb+FsZWBf5dXWF4aqORx+p2xOcOVVtXyqLribBu+gYKVH8ScaEy2eInq
	p+pMF+Ngj08b3pGrXU4yop2jv6qVGMEsPnFRqcyr57r2x1Jw73g9OTTZhoKUmiUthlIw7XtcPXy
	9XVC3/TyKY7h6Vfrn3w/j3XEO97xJryDmGkbqvt/Q3u3k+paE/7yTKJ4IDKKm2cMLB2vYEJnI8a
	Imf0fwvPmw9gkYC7KPo+KRz5aqBzw2R28RpuGBvXSbRsn7rvdgfNh+jaF+oct7YUzinlAAGCQxP
	UOwJtSt/M36szXvwRD+Bfia1fBsASIJWKzVzvnPoT6cybAKh2QX4s1gsq1FiC3s+r8GSrJn4U6z
	PRnt3je8IKkdgK6HQLSck/79nPQOtahxli8U/WyQbD2DzInTVC9Fc
X-Received: by 2002:a05:622a:1792:b0:55e:e89:9d7b with SMTP id
 d75a77b69052e-55eab5deffcmr101871961cf.67.1797230952692; Sun, 13 Dec 2026
 22:49:12 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-huaqin-hqwi-tm2127-v2-0-54b6dd89a830@gmail.com>
 <20261214-huaqin-hqwi-tm2127-v2-3-54b6dd89a830@gmail.com> <ax9hyuteZftNCEZs@qby-laptop>
In-Reply-To: <ax9hyuteZftNCEZs@qby-laptop>
From: Miqi Zhang <tsubakui39@gmail.com>
Date: Mon, 14 Dec 2026 14:49:00 +0800
X-Gm-Features: Aa3M54pajpS3NN-Fs_gF_mocvLwboSDQe8BL0Xpq3H2oAVqH8DDMqWM8pjm68kY
Message-ID: <CAA=we4-uBwL9rEkK4TVrjm3hqM7weKWv2KksVN_3F8J8MzNXLQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] platform/x86: bitland-mifs-wmi: Export notifier registration
To: Mingyou Chen <qby140326@gmail.com>
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 26/12/14 11:36AM, Mingyou Chen wrote:
> How about add a stub implementation to avoid the undefined reference
> error?

Sure, I'll add that in v3. I'll wait a couple of days for any other
feedback before sending it.
