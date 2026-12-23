Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031703;
	b=FJS0eRkYs+A9EjMeknE63rchenpLBt3O7TWPfUNpCSGEpYcXzktgZWk1DeJktaPW1qpQ
	 /CmrD2tl8Uf+kGQVYgVJpqLDkw3yd9O10G71CJOOiQnu8MHORc6aAI6Y0Mh6ret3d6wZk
	 XBn9Kaaj1jha+nZTYUrWz6PSz2RTGMGCmH1/5pyrPDbqCdvsA8DEamHRpevHqnUI1+FIg
	 bdO7hQPT4lnPn87vn0tMrsVnvWa09G6USKxKFuASbK/O9uHycPCSuczrWQ2vEkzzdlkcW
	 7YI++6D359y3Y5wgoBX//sAkMF9QuY6i0hpiS2r4QtEKEstLVu1DMbaihONBZrW8zPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3LQPdL/qGj4GgY+LlWsSv/XYn38ePb+lIGa8hqEgGGk=;
	b=Co+Fx6brF7aylf3oAQ24j9W3BLivWy5ABHiulFTVkhfIrb/VNrfSyedj8ybnE4z9sdgW
	 kRN0BcqzHgbzFWcqnNwFDosUKBcjb2x9TQXRrUYHgnhMbc+941X7Y8JBfHo0kLNVCIw1t
	 dxY7arFvu6cUJKpNJ6QcbrhVrIT/42cKx4rCawXdIXvsnA7eispLIItx9uTanYEn7/tXj
	 5rPh6LH1lP86na0y5sYTyI2yT06vMmzKHQZqlklUW6FVtj6AQ+MuYwd84M/OVVytlVTKq
	 69zBzMEqEfKliuIzfsy55g79Q30C+D7iVVd/XT35OCCKpGB1AIhHGqnrjZNv++rfd+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwKRp3qW;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A95606A31F
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 13:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A95606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwKRp3qW
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f1cbd04987so525000e0c.0
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 05:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031702; x=1798636502; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3LQPdL/qGj4GgY+LlWsSv/XYn38ePb+lIGa8hqEgGGk=;
        b=YwKRp3qWU8ixrpUQ8uWQDPm3DMXFpvsHcL1q3wGpwl7RTC4QmaNmiSlbJ4d0p7rVwl
         XArpjhxXEq+2xVwSCJNhm0Y6WYy7Xy3Jyv8KgX87i3FgfT+LPUb7Wb3xvNDvsqwNzQb7
         ySQ9n62AB5lONa9yV6ZQJ/sJzg2aLW/cXJyHa0QjsHgxuUplMhBbTbG5qgu9z/AZ9yVO
         v7idlScB6UIOyeOQCyO9f6ctlbeavX+bHAql7sSl8fSHXNHdqh1nOOlSUqyeNKzNa0Ez
         PeSob5GqWXP/Ngfmjkd/zUkpBFGLxDQnuXLhEdsVVmDXpqFkhBMN858Ha+8jUCXxY89F
         Jm4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031702; x=1798636502;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3LQPdL/qGj4GgY+LlWsSv/XYn38ePb+lIGa8hqEgGGk=;
        b=nOw6NDLU3QimgOpZf38hpQCNBptYVPRiar9uzfDYA/KHK2vLiSp2PdB2NjtGtwNlgy
         mz6TJlyGP0k/Bui5IUiQq2wBwaGA0PWZstO6QjpzzZJvnq1tLBWyXwZXphuUewjKF8lm
         wc5GJo04aOUDGPfyuKr1d3nVkckQcikR9XiI4Xx5TjcscsQLOu3nNGLQGxxtXEsvymN0
         DYHFVyFilaJD1dfQGXHyZ/TXA7v5eqB1P+Eroe04XUxndL3AMLccah2pollRfJ/ZVOee
         Z4+KMEinqq/+I2yAB1mwxpwydG9VVg0BQVxsMOzaJ3DdpBHEQqjUYQAwLw85LCzpiZ1T
         V3lg==
X-Forwarded-Encrypted: i=1; AL+hErGaPPxRMR65r3HIIhSMI1+ecHO+pW+enSTL1cV1Ih7LHxaEhm/fTlF5rfiz3ZN7AZdjzh4eLSLeV582ZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBXq9WPV/gmXfLncvuPhvb5pv6N3KFqsMeU+RZHiY+WfhpSuHh
	uLdwvCA326vARRqVDjIfQLHHRwerICuOa/v2lnDeDtB78mpRUP4VtSZy
X-Gm-Gg: AZFdTZdExdCtl/348XKbGRRoCy9klKcaUIrPEnUZ/codyJX60t2Wwn7qMFKNYa5uYnw
	yNbWbWC10X+KHaXo+x0XDt7VzkbnT9/vCnXNy5N7tIHsS5vurnMRVa8GEVIdun9Z79gtUqLTrMq
	MIEmSCKYNILIJ88GacG3tdscQCpbovMUyCLfXyumNGkUDvtC2tHqkVl1yYxSFftka0TneyvMD3W
	dQI0T+YW6FTbY79SWH7+toqz4J/2PLRcNkedGYE6h6KAkquE94ts6k0DzpF9kf4E8/Xke54TTDI
	GQWvnwIxDojK25fmEQZ+ko9UGxDZpl3Y7qY6gloz/o2Ki0TRLut4oOnITah3IDhomJlzy0Zwf1r
	klK5WyH5ES8iHUxcYsLjeU9CDv75MF3Mn9pHTp3Xrxw/UUg512OKjhP2aubx18UYk25pg4oP4+j
	4Izu1TdJH4OUFSr8y5WzcVcy+6PUbpLq4+Q698F4M9FCETqrQO0CsOrE+EjG+hIfa9wLn9vE9ZW
	E/1AJKMPO0RByY91zS7KMuhjirmF2/gyKsS1f6O70RHzFcYYq9449K1XEv/a1L1heE7ceP21kLI
	rgc2Eomn3Lha9CtRUQ5yXF+QOcYKZWVIE0zWRW5J264M60aCGX4a29eS+z9cw0F7Gdl+JD67t7c
	Ze80pmqVacwjiTiM7AT7FxLrxHVmEB5H3XpS9M4k0duxc+saaLHrGpxR0bRmsvOJtoay4csxQSP
	yXUMuzmxvvu250QA==
X-Received: by 2002:a05:6122:4907:b0:5ea:91d2:32f8 with SMTP id 71dfb90a1353d-5f1f4b78b50mr1713960e0c.8.1798031701723;
        Wed, 23 Dec 2026 05:15:01 -0800 (PST)
Received: from localhost (2a01cb20411d7100bdb7ed5f58fe8dbd.ipv6.abo.wanadoo.fr. [2a01:cb20:411d:7100:bdb7:ed5f:58fe:8dbd])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d902913esm3872744e0c.10.2026.12.23.05.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:15:01 -0800 (PST)
From: Jerome Tollet <jerome.tollet@gmail.com>
To: Vegard Hagen <veghag@gmail.com>
Cc: linux@roeck-us.net, jdelvare@suse.com, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org, yahoo@perenite.com, brian@bmak.me,
 vegard@stonegarden.dev, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hwmon: (it87) Select register bank 0 on IT8613E
Date: Wed, 23 Dec 2026 09:14:09 -0400
Message-ID: <179803164996.8367.8201755523464244673.it87-v2@gmail.com>
In-Reply-To: <20261223112410.48011-2-veghag@gmail.com>
References: <20261223112410.48011-1-veghag@gmail.com>
 <20261223112410.48011-2-veghag@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 23, 2026, Vegard Hagen wrote:
> Select bank 0 before accessing the chip, and restore the previous bank
> afterwards in case the firmware depends on it.

I tested both v2 patches on the same Intel N100 system with an IT8613E,
running Linux 7.4. The chip probed successfully, and all three
temp*_type attributes remained visible and reported the same types as
before. Repeated concurrent reads of those attributes and fan2_input
all succeeded.

I used OpenAI Codex to build the module and run the checks. Patch 2
needed a context-only adjustment to apply to 7.4.

Thanks,
Jerome
